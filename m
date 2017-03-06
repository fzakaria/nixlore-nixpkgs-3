From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.'@captainsafia/legit': init at 2.0.1
Date: Mon, 06 Mar 2017 16:24:47 +0000
Message-ID: <23509.c284448522@nixpkgs.nixlore.dev>
In-Reply-To: <23509@nixpkgs.nixlore.dev>
References: <23509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23509#issuecomment-284448522
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would add an alias to `all-packages.nix`:

```
  legit = nodePackages.'@captainsafia/legit';
```
