From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: optionally wrap mediaplayer.py
Date: Tue, 19 May 2020 20:26:54 +0000
Message-ID: <88080.r414796969@nixpkgs.nixlore.dev>
In-Reply-To: <88080@nixpkgs.nixlore.dev>
References: <88080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88080#pullrequestreview-414796969
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. `waybar-mediaplayer.py` prints out some `playerctl`-related warnings, but this doesn't to appear impact functionality, so it should be fine.

```
https://github.com/NixOS/nixpkgs/pull/88080
1 package built:
waybar
```

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
