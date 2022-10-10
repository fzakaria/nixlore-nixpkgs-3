From: "GlassGhost" <GlassGhost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spellchecking - Hyphenation - Thesaurus
Date: Mon, 10 Oct 2022 20:13:02 +0000
Message-ID: <14430.c1273768835@nixpkgs.nixlore.dev>
In-Reply-To: <14430@nixpkgs.nixlore.dev>
References: <14430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14430#issuecomment-1273768835
X-GitHub-Login: GlassGhost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  environment.systemPackages = with pkgs; [
    # basic computer software
    libreoffice
    hyphen
    hunspell
    hunspellDicts.en_US
    hunspellDicts.en-us
```

LibreOffice still gives "Missing Hyphenation Data. Please install the hyphenation package for locale “en-US”."
even after correct installation of the above packages. Is this a pathing or naming issue How can I help?
