From: "zopsicle" <zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Visual Studio Code editor
Date: Sun, 29 Mar 2020 13:16:39 +0000
Message-ID: <14354.c605634145@nixpkgs.nixlore.dev>
In-Reply-To: <14354@nixpkgs.nixlore.dev>
References: <14354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14354#issuecomment-605634145
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across this issue in a web search for “nixpkgs vscode unfree” in the hope to find clarification. The licensing issue is now clear to me: Microsoft offers only an unfree build of their otherwise free code. To help future visitors I post this here, since it’s what Startpage/DDG point to.

It appears the [_vscodium_](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscodium.nix#L35) package in Nixpkgs outputs a free build of VS Code, under the MIT license. There are some differences in the final product but those are only cosmetic, removal of telemetry, and the name of the executable. It also seems to be entirely up-to-date with the unfree version.

It would be nice if this somehow showed up if you searched for “vscode” in the [packages page](https://nixos.org/nixos/packages.html). Of course it doesn’t now, since “vscode” is not a substring of “vscodium”.
