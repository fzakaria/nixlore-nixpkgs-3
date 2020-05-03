From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashtop: init at 0.8.23
Date: Sun, 03 May 2020 21:47:09 +0000
Message-ID: <86673.r404660539@nixpkgs.nixlore.dev>
In-Reply-To: <86673@nixpkgs.nixlore.dev>
References: <86673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86673#pullrequestreview-404660539
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When I run this in a pure nix-shell (`nix-shell -p bashtop --pure -I nixpkgs=.`), the net and processes widgets don't work, nor does it detect the name of my CPU, and exiting leaves artifacts from the UI. Sorry I can't help much more than that, at the moment. Image of uncleared terminal attached below:

![image](https://user-images.githubusercontent.com/28582702/80926506-9c727880-8d4c-11ea-9a2e-be9cf418ee7a.png)

That said, in a normal `nix-shell` (like the one `nixpkgs-review` drops you into), it works perfectly. Probably impurities of my Arch+Nix system leaking through.
