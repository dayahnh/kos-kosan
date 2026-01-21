<?php

namespace App\Filament\Resources\BoardingHouses;

// ... imports lainnya

use App\Filament\Resources\BoardingHouses\Pages\CreateBoardingHouse;
use App\Filament\Resources\BoardingHouses\Pages\EditBoardingHouse;
use App\Filament\Resources\BoardingHouses\Pages\ListBoardingHouses;
use App\Filament\Resources\BoardingHouses\Schemas\BoardingHouseForm;
use App\Filament\Resources\BoardingHouses\Tables\BoardingHousesTable;
use App\Models\BoardingHouse;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Tables\Table;
// Wajib ada dua baris ini agar tidak error:
use UnitEnum;
use BackedEnum;

class BoardingHouseResource extends Resource
{
    protected static ?string $model = BoardingHouse::class;

    // Gunakan tipe data lengkap: string | BackedEnum | null
    protected static string | BackedEnum | null $navigationIcon = 'heroicon-o-home-modern';

    // Gunakan tipe data lengkap: string | UnitEnum | null
    protected static string | UnitEnum | null $navigationGroup = 'Boarding House Management';

    protected static ?string $recordTitleAttribute = 'Boarding House';

    // ... method form, table, dll biarkan seperti semula

    public static function form(Schema $schema): Schema
    {
        return BoardingHouseForm::configure($schema);
    }

    public static function table(Table $table): Table
    {
        return BoardingHousesTable::configure($table);
    }

    public static function getRelations(): array
    {
        return [
            //
        ];
    }

    public static function getPages(): array
    {
        return [
            'index' => ListBoardingHouses::route('/'),
            'create' => CreateBoardingHouse::route('/create'),
            'edit' => EditBoardingHouse::route('/{record}/edit'),
        ];
    }
}