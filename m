From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Video conferences are not working with Firefox
Date: Fri, 15 May 2020 06:07:06 +0000
Message-ID: <87835.c629047415@nixpkgs.nixlore.dev>
In-Reply-To: <87835@nixpkgs.nixlore.dev>
References: <87835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87835#issuecomment-629047415
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigating the differences between nixos.firefox and nixos.firefox-bin, in particular:

```
dependency: firefox -> firefox-bin
-------------------------
ffmpeg: 3.4.7 -> 4.2.2
libva: missing -> 2.7.1
```
