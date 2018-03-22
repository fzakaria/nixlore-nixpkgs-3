From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Thu, 22 Mar 2018 22:45:25 +0000
Message-ID: <37012.c375481988@nixpkgs.nixlore.dev>
In-Reply-To: <37012@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#issuecomment-375481988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37012&attempt_id=a22f0221-d9c5-4a04-828b-93200f9c1f29)

Attempted: darwin.libiconv, gettext, libiconv, streamripper

The following builds were skipped because they don't evaluate on x86_64-darwin: pcmciaUtils

Partial log (click to expand)
```
cannot build derivation '/nix/store/c97c5xylzxv2lq59n4kfv4rh2q6lgmji-CF-osx-10.10.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/smyycpha08phf6gfaxhsnxgsinwpx5b4-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/sjgwx8g6qafjwrns5f8zfx0wdd5xi83f-python-2.7.14.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/k3jvpbxrxnkiv85incn9biqwxa3i9md7-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/s526axh62chwj0rj3r0mfmln3mkpd023-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8hky7n7x0qfq0md84mxs47bdxv46qncr-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/nab25qsimh9cyimn47n68np0dfpw3j40-python-2.7.14.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/h5aiada57ihi9dmr93v7lxl7vqp3hang-glib-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/gvsybch11ywyzchp31sa9irsdnin8z62-streamripper-1.64.6.drv': 7 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3kacb294b8lk7rgwkdvk2qbbsw83kjqs-gettext-0.19.8.drv', '/nix/store/gm7cgjc3bgc74lc45rrnbz7df2ahkcib-libiconv-osx-10.11.6.drv', '/nix/store/gvsybch11ywyzchp31sa9irsdnin8z62-streamripper-1.64.6.drv' failed
```
