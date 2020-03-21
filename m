From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Sat, 21 Mar 2020 18:08:39 +0000
Message-ID: <83021.c602081257@nixpkgs.nixlore.dev>
In-Reply-To: <83021@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#issuecomment-602081257
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run it, after selecting a collection type, the UI stays frozen:
```
***   undef is not of type Gtk2::Widget at /nix/store/vgx575rq53c02vvryw8k4pzxvhdv2689-gcstar-1.7.1/bin/../lib/gcstar/GCGraphicComponents/GCBaseWidgets.pm line 1013.
```

Maybe you need wrapGappsHook ?
