From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bonzomatic: init at 2018-03-29
Date: Fri, 20 Apr 2018 09:57:31 +0000
Message-ID: <39171.r113917835@nixpkgs.nixlore.dev>
In-Reply-To: <39171@nixpkgs.nixlore.dev>
References: <39171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39171#pullrequestreview-113917835
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested this locally, works without problems. It need a simple `config.json` file in the current working directory to get started though. Here's one:

```json
{
  "window":{
    "width":1440,
    "height":900,
    "fullscreen":false
  },
  "font":{
    "file":"/nix/store/h17zrpn0zfgx0p65ic457kb9plwll3n0-nerdfonts-1.1.0/share/fonts/truetype/NerdFonts/Iosevka Nerd Font Complete.ttf",
  }
}
```

(I got the font path with `fc-list`)

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
