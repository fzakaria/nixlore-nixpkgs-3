From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of builderDefsPackage
Date: Mon, 09 Feb 2015 05:44:09 +0000
Message-ID: <4210.c73460242@nixpkgs.nixlore.dev>
In-Reply-To: <4210@nixpkgs.nixlore.dev>
References: <4210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4210#issuecomment-73460242
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

78 left:

```
pkgs/applications/misc/vue/default.nix:builderDefsPackage
pkgs/applications/networking/instant-messengers/oneteam/default.nix:builderDefsPackage
pkgs/applications/networking/instant-messengers/vacuum/default.nix:builderDefsPackage
pkgs/applications/science/logic/cvc3/default.nix:builderDefsPackage
pkgs/applications/science/logic/iprover/default.nix:builderDefsPackage
pkgs/applications/science/logic/leo2/default.nix:builderDefsPackage
pkgs/applications/science/logic/minisat/default.nix:builderDefsPackage
pkgs/applications/science/logic/opensmt/default.nix:builderDefsPackage
pkgs/applications/science/logic/satallax/default.nix:builderDefsPackage
pkgs/applications/science/logic/spass/default.nix:builderDefsPackage
pkgs/applications/science/logic/tptp/default.nix:builderDefsPackage
pkgs/applications/science/math/gap/default.nix:builderDefsPackage
pkgs/applications/science/math/singular/default.nix:builderDefsPackage
pkgs/applications/version-management/veracity/default.nix:builderDefsPackage
pkgs/applications/window-managers/fbpanel/default.nix:builderDefsPackage
pkgs/applications/window-managers/stalonetray/default.nix:builderDefsPackage
pkgs/build-support/builder-defs/template-auto-callable.nix:builderDefsPackage
pkgs/data/fonts/andagii/default.nix:builderDefsPackage
pkgs/data/fonts/anonymous-pro/default.nix:builderDefsPackage
pkgs/data/fonts/cm-unicode/default.nix:builderDefsPackage
pkgs/data/fonts/eb-garamond/default.nix:builderDefsPackage
pkgs/data/fonts/gentium/default.nix:builderDefsPackage
pkgs/data/fonts/inconsolata/default.nix:builderDefsPackage
pkgs/data/fonts/oldstandard/default.nix:builderDefsPackage
pkgs/data/fonts/source-code-pro/default.nix:builderDefsPackage
pkgs/data/fonts/tempora-lgc/default.nix:builderDefsPackage
pkgs/data/fonts/theano/default.nix:builderDefsPackage
pkgs/development/compilers/eql/default.nix:builderDefsPackage
pkgs/development/interpreters/angelscript/default.nix:builderDefsPackage
pkgs/development/interpreters/j/default.nix:builderDefsPackage
pkgs/development/interpreters/kona/default.nix:builderDefsPackage
pkgs/development/interpreters/picolisp/default.nix:builderDefsPackage
pkgs/development/interpreters/regina/default.nix:builderDefsPackage
pkgs/development/libraries/allegro/5-unstable.nix:builderDefsPackage
pkgs/development/libraries/allegro/5.nix:builderDefsPackage
pkgs/development/libraries/allegro/default.nix:builderDefsPackage
pkgs/development/libraries/box2d/2.0.1.nix:builderDefsPackage
pkgs/development/libraries/box2d/default.nix:builderDefsPackage
pkgs/development/libraries/cgui/default.nix:builderDefsPackage
pkgs/development/libraries/dssi/default.nix:builderDefsPackage
pkgs/development/libraries/geoclue/default.nix:builderDefsPackage
pkgs/development/libraries/ggz_base_libs/default.nix:builderDefsPackage
pkgs/development/libraries/libfixposix/default.nix:builderDefsPackage
pkgs/development/libraries/libgdata/0.6.nix:builderDefsPackage
pkgs/development/libraries/ois/default.nix:builderDefsPackage
pkgs/development/libraries/openscenegraph/default.nix:builderDefsPackage
pkgs/development/libraries/speech-tools/default.nix:builderDefsPackage
pkgs/development/libraries/srtp/default.nix:builderDefsPackage
pkgs/development/libraries/unicap/default.nix:builderDefsPackage
pkgs/development/tools/build-managers/bam/default.nix:builderDefsPackage
pkgs/games/atanks/default.nix:builderDefsPackage
pkgs/games/gl-117/default.nix:builderDefsPackage
pkgs/games/glestae/default.nix:builderDefsPackage
pkgs/games/sauerbraten/default.nix:builderDefsPackage
pkgs/games/soi/default.nix:builderDefsPackage
pkgs/games/stardust/default.nix:builderDefsPackage
pkgs/games/the-butterfly-effect/default.nix:builderDefsPackage
pkgs/games/warmux/default.nix:builderDefsPackage
pkgs/games/xconq/default.nix:builderDefsPackage
pkgs/misc/drivers/foo2zjs/default.nix:builderDefsPackage
pkgs/os-specific/linux/untie/default.nix:builderDefsPackage
pkgs/servers/http/4store/default.nix:builderDefsPackage
pkgs/servers/http/joseki/default.nix:builderDefsPackage
pkgs/tools/filesystems/smbnetfs/default.nix:builderDefsPackage
pkgs/tools/filesystems/udftools/default.nix:builderDefsPackage
pkgs/tools/filesystems/xtreemfs/default.nix:builderDefsPackage
pkgs/tools/graphics/barcode/default.nix:builderDefsPackage
pkgs/tools/graphics/welkin/default.nix:builderDefsPackage
pkgs/tools/graphics/zbar/default.nix:builderDefsPackage
pkgs/tools/misc/xdaliclock/default.nix:builderDefsPackage
pkgs/tools/networking/altermime/default.nix:builderDefsPackage
pkgs/tools/networking/mtr/default.nix:builderDefsPackage
pkgs/tools/networking/philter/default.nix:builderDefsPackage
pkgs/tools/networking/ripmime/default.nix:builderDefsPackage
pkgs/tools/networking/tftp-hpa/default.nix:builderDefsPackage
pkgs/tools/networking/wavemon/default.nix:builderDefsPackage
pkgs/tools/system/ioping/default.nix:builderDefsPackage
pkgs/tools/typesetting/tex/disser/default.nix:builderDefsPackage
```
