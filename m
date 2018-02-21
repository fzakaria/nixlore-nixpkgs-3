From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dash-to-dock: v61 -> v62
Date: Wed, 21 Feb 2018 12:19:08 +0000
Message-ID: <35269.c367308634@nixpkgs.nixlore.dev>
In-Reply-To: <35269@nixpkgs.nixlore.dev>
References: <35269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35269#issuecomment-367308634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35269&attempt_id=c1e2a7ad-e9be-4f27-ab46-69a10ec6b873)

Partial log (click to expand)
```
mkdir -p /nix/store/hmszbn3r6x64g0ia8731kzfmv9p5w24i-gnome-shell-dash-to-dock-v62/share/gnome-shell/extensions/dash-to-dock@micxgx.gmail.com
cp -r ./_build/* /nix/store/hmszbn3r6x64g0ia8731kzfmv9p5w24i-gnome-shell-dash-to-dock-v62/share/gnome-shell/extensions/dash-to-dock@micxgx.gmail.com/
rm -fR _build
echo done
done
glibPreFixupPhase
post-installation fixup
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/hmszbn3r6x64g0ia8731kzfmv9p5w24i-gnome-shell-dash-to-dock-v62
/nix/store/hmszbn3r6x64g0ia8731kzfmv9p5w24i-gnome-shell-dash-to-dock-v62
```
