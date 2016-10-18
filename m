From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron fails to build on OSX because assertion fails in libcap/default.nix
Date: Tue, 18 Oct 2016 18:22:29 +0000
Message-ID: <19308.c254594874@nixpkgs.nixlore.dev>
In-Reply-To: <19308@nixpkgs.nixlore.dev>
References: <19308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19308#issuecomment-254594874
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer The binary distribution of Electron comes as a .app bundle. I put together a .nix expression that downloads and unpacks Electron.app from the .zip file and puts it in `$out/Applications`—but I'm not sure it does what I want. At the very least, it doesn't seem to put `electron` into my path. How should I install a .app file?

Thanks for the help!
