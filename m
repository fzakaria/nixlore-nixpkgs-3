From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode 1.43 breaks default extensions
Date: Sat, 02 Jan 2021 07:47:43 +0000
Message-ID: <83288.c753444357@nixpkgs.nixlore.dev>
In-Reply-To: <83288@nixpkgs.nixlore.dev>
References: <83288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83288#issuecomment-753444357
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must have accidentally assigned this, I don't know anything about the VSCode wrapper :( I unassigned myself.

I found https://github.com/nix-community/home-manager/issues/1260, which seems likely to be the same issue. Since that place is for home-manager, it seems likely to need solving there, unless the [vscode-with-extensions package here](https://github.com/NixOS/nixpkgs/blob/a8040c700ab2c08b2437d65dac7dbabc77f6b014/pkgs/applications/editors/vscode/with-extensions.nix#L72-L74) no longer works with the [configuration setup in home-manager](https://github.com/nix-community/home-manager/blob/7e5fee4268f53be8758598b7634dff8b3ad8a22b/modules/programs/vscode.nix#L120-L143).
