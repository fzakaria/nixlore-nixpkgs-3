From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Improve Unicode coverage
Date: Mon, 22 Feb 2016 15:24:35 +0000
Message-ID: <10470.c187228303@nixpkgs.nixlore.dev>
In-Reply-To: <10470@nixpkgs.nixlore.dev>
References: <10470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10470#issuecomment-187228303
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy the list of fonts into a config entry:

```
  fonts.fonts = with pkgs; [ ... ];
```

I've been thinking about a `fonts.enableUnicodeCoverage = true` switch, which would be more maintainable.
