From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: siunitx in latex is broken
Date: Sun, 24 Jun 2018 08:54:55 +0000
Message-ID: <16366.c399740440@nixpkgs.nixlore.dev>
In-Reply-To: <16366@nixpkgs.nixlore.dev>
References: <16366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16366#issuecomment-399740440
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test case works for me now on 18.03 with
```
nix-shell -p 'texlive.combine { inherit (texlive) scheme-small siunitx; }' -Q
```

It's probably OK since texlive-2016, and just noone's recalled this ticket.
