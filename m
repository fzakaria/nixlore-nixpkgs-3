From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks: patch sw_vers and gcc
Date: Sat, 16 Feb 2019 23:12:52 +0000
Message-ID: <55580.c464398125@nixpkgs.nixlore.dev>
In-Reply-To: <55580@nixpkgs.nixlore.dev>
References: <55580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55580#issuecomment-464398125
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having trouble installing neovim because of this issue. I am new to nix. Any suggestions on how I can get this fix to overcome my issue? Thanks

I get:

```
building '/nix/store/yh1nidzn34rkpqh2k070zbcpcg0w3dv1-lua5.1-mpack-1.0.7-0.drv'...
unpacking sources
unpacking source archive /nix/store/w1xca9032cbmmmq9437bsg6kh0l6k184-mpack-1.0.7-0.src.rock
sh: sw_vers: command not found
Warning: The directory '/homeless-shelter/.cache/luarocks' or its parent directory is not owned by the current user and the cache has been disabled. Please check the permissions and owner of that directory. If executing /nix/store/8r4c73pjlj6wdk0id6xl8p4j9wy203kz-luarocks-2.4.4/bin/.luarocks-wrapped with sudo, you may want sudo's -H flag.

Done. You may now enter directory
mpack-1.0.7-0/libmpack-lua-1.0.7
and type 'luarocks make' to build.
source root is ./mpack-1.0.7-0/libmpack-lua-1.0.7
chmod: --: No such file or directory
builder for '/nix/store/yh1nidzn34rkpqh2k070zbcpcg0w3dv1-lua5.1-mpack-1.0.7-0.drv' failed with exit code 1
cannot build derivation '/nix/store/yj3fg41bdpnx80cc92f5632vxk5zsykz-luajit-2.1.0-beta3-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yqzryphbdpcrhjipp7mnip1h9srkjp11-neovim-unwrapped-0.3.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yz2q2i3r0jha6w26y35nwfqfsw1hp0zf-neovim-0.3.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3ihbv8pvqxr0p2l8r3v53c09havqy7wk-system-applications.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2wz29fbcrs02yzgd7gk8mc20g14q134a-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/db1nx2690ksbxzvrxmnz9jimb0y5z3wy-darwin-system-19.03pre-git.drv': 1 dependencies couldn't be built
error: build of '/nix/store/db1nx2690ksbxzvrxmnz9jimb0y5z3wy-darwin-system-19.03pre-git.drv' failed
```
