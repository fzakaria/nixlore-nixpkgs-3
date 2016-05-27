From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't owerride wrapper
Date: Fri, 27 May 2016 10:24:00 +0000
Message-ID: <15743.c222112930@nixpkgs.nixlore.dev>
In-Reply-To: <15743@nixpkgs.nixlore.dev>
References: <15743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15743#issuecomment-222112930
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, indeed. It's a hardcoded list in `all-packages.nix`:

```
    plugins = [
      urxvt_perl
      urxvt_perls
      urxvt_tabbedex
      urxvt_font_size
      urxvt_theme_switch
    ];
```
