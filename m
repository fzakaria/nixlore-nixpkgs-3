From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build gtkstyle support for qt with runtime enable/disable
Date: Fri, 09 Oct 2015 19:17:09 +0000
Message-ID: <7306.c146965053@nixpkgs.nixlore.dev>
In-Reply-To: <7306@nixpkgs.nixlore.dev>
References: <7306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7306#issuecomment-146965053
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any option to use gtk style for qt apps in NixOS at all?
With

```
      qt48Full = pkgs.qt48Full.override { gtkStyle = true; };
      qt53 = pkgs.qt53.override { gtkStyle = true; };
```

some applications wouldn''t compile (e.g. LibreOffice).
