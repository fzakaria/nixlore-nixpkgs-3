From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Tue, 21 Jun 2016 10:49:10 +0000
Message-ID: <16391.c227405183@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-227405183
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: attribute ‘rotating’ missing, at /home/joko/playground/nixpkgs/pkgs/tools/typesetting/tex/dblatex/default.nix:4:26
```

CTAN reports that "The pack­age is now part of the la­tex-graph­ics bun­dle" (Source: https://www.ctan.org/pkg/rotating?lang=en), is it ok to change this dependency ("rotating") with "graphics"?
