From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No documentation for listings latex package
Date: Wed, 06 Jan 2016 07:02:04 +0000
Message-ID: <12174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12174
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to have documentation for the latex `listings`. Unfortunately, `texdoc` always fails:

```
$ texdoc listings
Sorry, no documentation found for listings.
```

I installed texlive with

``` nix
{
texlive = texlive.combine {
  inherit (texlive) scheme-full;
};
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12174
