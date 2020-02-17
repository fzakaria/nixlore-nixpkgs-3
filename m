From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rambox: don't build from sources
Date: Mon, 17 Feb 2020 21:27:14 +0000
Message-ID: <80370.c587164439@nixpkgs.nixlore.dev>
In-Reply-To: <80370@nixpkgs.nixlore.dev>
References: <80370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80370#issuecomment-587164439
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The non-pro version does not start for me (also it is called ramboxpro atm):

$ ramboxpro
App threw an error during load
Error: EEXIST: file already exists, mkdir '/home/joerg/.config/Rambox'
    at Object.mkdirSync (fs.js:731:3)
    at make (/nix/store/dc6rvad9ln7nnm8nmi10qxnq5d8aybgk-rambox-0.7.3/opt/RamboxPro/resources/app.asar.unpacked/node_modules/make-dir/index.js:61:12)
    at Function.module.exports.sync (/nix/store/dc6rvad9ln7nnm8nmi10qxnq5d8aybgk-rambox-0.7.3/opt/RamboxPro/resources/app.asar.unpacked/node_modules/make-dir/index.js:84:9)
    at ElectronStore.get store [as store] (/nix/store/dc6rvad9ln7nnm8nmi10qxnq5d8aybgk-rambox-0.7.3/opt/RamboxPro/resources/app.asar.unpacked/node_modules/conf/index.js:141:13)
    at new Conf (/nix/store/dc6rvad9ln7nnm8nmi10qxnq5d8aybgk-rambox-0.7.3/opt/RamboxPro/resources/app.asar.unpacked/node_modules/conf/index.js:46:26)
    at new ElectronStore (/nix/store/dc6rvad9ln7nnm8nmi10qxnq5d8aybgk-rambox-0.7.3/opt/RamboxPro/resources/app.asar.unpacked/node_modules/electron-store/index.js:20:3)
    at Object.<anonymous> (/nix/store/dc6rvad9ln7nnm8nmi10qxnq5d8aybgk-rambox-0.7.3/opt/RamboxPro/resources/app.asar.unpacked/electron/main.js:21:16)
    at Object.<anonymous> (/nix/store/dc6rvad9ln7nnm8nmi10qxnq5d8aybgk-rambox-0.7.3/opt/RamboxPro/resources/app.asar.unpacked/electron/main.js:509:3)
    at Module._compile (internal/modules/cjs/loader.js:693:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:704:10)
A JavaScript error occurred in the main process
Uncaught Exception:
Error: EEXIST: file already exists, mkdir '/home/joerg/.config/Rambox'
    at Object.mkdirSync (fs.js:731:3)
    at make (/nix/store/dc6rvad9ln7nnm8nmi10qxnq5d8aybgk-rambox-0.7.3/opt/RamboxPro/resources/app.asar.unpacked/node_modules/make-dir/index.js:61:12)
    at Function.module.exports.sync (/nix/store/dc6rvad9ln7nnm8nmi10qxnq5d8aybgk-rambox-0.7.3/opt/RamboxPro/resources/app.asar.unpacked/node_modules/make-dir/index.js:84:9)
    at ElectronStore.get store [as store] (/nix/store/dc6rvad9ln7nnm8nmi10qxnq5d8aybgk-rambox-0.7.3/opt/RamboxPro/resources/app.asar.unpacked/node_modules/conf/index.js:141:13)
    at new Conf (/nix/store/dc6rvad9ln7nnm8nmi10qxnq5d8aybgk-rambox-0.7.3/opt/RamboxPro/resources/app.asar.unpacked/node_modules/conf/index.js:46:26)
    at new ElectronStore (/nix/store/dc6rvad9ln7nnm8nmi10qxnq5d8aybgk-rambox-0.7.3/opt/RamboxPro/resources/app.asar.unpacked/node_modules/electron-store/index.js:20:3)
    at Object.<anonymous> (/nix/store/dc6rvad9ln7nnm8nmi10qxnq5d8aybgk-rambox-0.7.3/opt/RamboxPro/resources/app.asar.unpacked/electron/main.js:21:16)
    at Object.<anonymous> (/nix/store/dc6rvad9ln7nnm8nmi10qxnq5d8aybgk-rambox-0.7.3/opt/RamboxPro/resources/app.asar.unpacked/electron/main.js:509:3)
    at Module._compile (internal/modules/cjs/loader.js:693:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:704:10)
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
