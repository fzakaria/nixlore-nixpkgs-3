From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbitcointrader: 1.40.13 -> 1.40.23
Date: Fri, 09 Nov 2018 01:47:32 +0000
Message-ID: <49968.c437221371@nixpkgs.nixlore.dev>
In-Reply-To: <49968@nixpkgs.nixlore.dev>
References: <49968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49968#issuecomment-437221371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49968&attempt_id=0a12deed-3a51-419e-8166-5a30bb0340a9)

Attempted: qtbitcointrader

Partial log (click to expand)
```
clang++ -stdlib=libc++ -o QtBitcoinTrader.app/Contents/MacOS/QtBitcoinTrader addrulegroup.o rulesmodel.o rulewidget.o scriptwidget.o scriptobject.o addscriptwindow.o addruledialog.o rulescriptparser.o ruleholder.o scriptobjectthread.o sound.o socket.o config_manager.o config_manager_dialog.o utils.o dock_host.o chartsview.o chartsmodel.o newsview.o newsmodel.o settingsdialog.o settingsgeneral.o settingsnetworkproxy.o settingsdialoglistelement.o settingsdecimals.o aboutdialog.o currencypairitem.o datafolderchusedialog.o debugviewer.o depthitem.o depthmodel.o exchange.o exchange_bitfinex.o exchange_bitstamp.o exchange_btcchina.o exchange_wex.o exchange_gocio.o exchange_indacoin.o exchange_bitmarket.o exchange_okcoin.o exchange_yobit.o exchange_binance.o exchange_bittrex.o feecalculator.o historyitem.o historymodel.o julyaes256.o julyhttp.o julylightchanges.o julyrsa.o julyscrolluponidle.o julyspinboxfix.o julyspinboxpicker.o julytranslator.o logthread.o main.o newpassworddialog.o orderitem.o ordersmodel.o orderstablecancelbutton.o passworddialog.o percentpicker.o qtbitcointrader.o thisfeatureunderdevelopment.o tradesitem.o tradesmodel.o translationdialog.o translationline.o updaterdialog.o apptheme.o logobutton.o networkmenu.o julylockfile.o featuredexchangesdialog.o allexchangesdialog.o allexchangesmodel.o exchangebutton.o qttraderinform.o timesync.o translationmessage.o indicatorengine.o currencymenu.o currencymenucell.o currencysignloader.o iniengine.o qrc_QtResource.o moc_addrulegroup.o moc_rulesmodel.o moc_rulewidget.o moc_scriptwidget.o moc_scriptobject.o moc_addscriptwindow.o moc_addruledialog.o moc_scriptobjectthread.o moc_config_manager.o moc_config_manager_dialog.o moc_settingsdialog.o moc_settingsgeneral.o moc_settingsnetworkproxy.o moc_settingsdialoglistelement.o moc_settingsdecimals.o moc_dock_host.o moc_chartsview.o moc_chartsmodel.o moc_newsview.o moc_newsmodel.o moc_aboutdialog.o moc_datafolderchusedialog.o moc_debugviewer.o moc_depthmodel.o moc_exchange.o moc_exchange_bitfinex.o moc_exchange_bitstamp.o moc_exchange_btcchina.o moc_exchange_wex.o moc_exchange_gocio.o moc_exchange_indacoin.o moc_exchange_bitmarket.o moc_exchange_okcoin.o moc_exchange_yobit.o moc_exchange_binance.o moc_exchange_bittrex.o moc_feecalculator.o moc_historymodel.o moc_julyhttp.o moc_julylightchanges.o moc_julyrsa.o moc_julyscrolluponidle.o moc_julyspinboxfix.o moc_julyspinboxpicker.o moc_julytranslator.o moc_logthread.o moc_newpassworddialog.o moc_ordersmodel.o moc_orderstablecancelbutton.o moc_passworddialog.o moc_percentpicker.o moc_qtbitcointrader.o moc_thisfeatureunderdevelopment.o moc_tradesmodel.o moc_translationdialog.o moc_translationline.o moc_updaterdialog.o moc_logobutton.o moc_networkmenu.o moc_julylockfile.o moc_featuredexchangesdialog.o moc_allexchangesdialog.o moc_allexchangesmodel.o moc_exchangebutton.o moc_qttraderinform.o moc_timesync.o moc_translationmessage.o moc_indicatorengine.o moc_currencymenu.o moc_currencymenucell.o moc_currencysignloader.o moc_iniengine.o   -lssl -lcrypto -lz -dead_strip -framework CoreFoundation -framework ApplicationServices -lQt5Widgets -L/lib -framework DiskArbitration -framework IOKit -lQt5Multimedia -lQt5Gui -lQt5Network -lQt5Script -lQt5Core -framework OpenGL -framework AGL
installing
install flags: SHELL=/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash install
make: Nothing to be done for 'install'.
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/349w8y7g789yxryxfan0drnmaf4nimlh-qtbitcointrader-1.40.23
postPatchMkspecs
postPatchMkspecs
/nix/store/349w8y7g789yxryxfan0drnmaf4nimlh-qtbitcointrader-1.40.23
```
