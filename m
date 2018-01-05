From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell fails on cmake & meson on macOS when using shipped bash
Date: Fri, 05 Jan 2018 19:48:54 +0000
Message-ID: <33272.c355648453@nixpkgs.nixlore.dev>
In-Reply-To: <33272@nixpkgs.nixlore.dev>
References: <33272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33272#issuecomment-355648453
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From #nix-darwin for anyone else running into this:
```
            <LnL> nix-env -f '<nixpkgs>' -iA bashInteractive            [14:16]
            <LnL> I think 1.12 will always use that instead of whatever is in
                  your PATH                                             [14:17]
```
