From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xp-pen-g430: rename to pentablet-driver & 20190820 -> 1.2.13.1
Date: Sun, 03 May 2020 19:15:29 +0000
Message-ID: <86666.r404648755@nixpkgs.nixlore.dev>
In-Reply-To: <86666@nixpkgs.nixlore.dev>
References: <86666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86666#pullrequestreview-404648755
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Maybe also add the following to the `pkgs/top-level/aliases.nix`:

```
xp-pen-g430 = pentablet-driver; # added 2020-05-03
```
