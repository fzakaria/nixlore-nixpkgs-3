From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawpile: init at 2.0.10
Date: Wed, 13 Jun 2018 13:58:15 +0000
Message-ID: <41920.c396947004@nixpkgs.nixlore.dev>
In-Reply-To: <41920@nixpkgs.nixlore.dev>
References: <41920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41920#issuecomment-396947004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41920&attempt_id=2c94727a-3c0c-4524-ae10-778c74bcfd05)

Attempted: drawpile

Partial log (click to expand)
```
                                                                 ^~~~~~~~~~~~~~
/build/drawpile-2.0.10/src/desktop/drawpile_autogen/IMAN36LHMA/moc_userlistwidget.cpp:127:65: note: suggested alternative: 'muteSelected'
         case 10: _t->selectionChanged((*reinterpret_cast< const QItemSelection(*)>(_a[1]))); break;
                                                                 ^~~~~~~~~~~~~~
                                                                 muteSelected
make[2]: *** [src/desktop/CMakeFiles/drawpile.dir/build.make:1192: src/desktop/CMakeFiles/drawpile.dir/drawpile_autogen/mocs_compilation.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:293: src/desktop/CMakeFiles/drawpile.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/nadnxvmlcx3sd529d9d0brgcdns1bb4f-drawpile-2.0.10.drv' failed with exit code 2
error: build of '/nix/store/nadnxvmlcx3sd529d9d0brgcdns1bb4f-drawpile-2.0.10.drv' failed
```
