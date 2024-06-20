From: "alisonjenkins" <alisonjenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC needs libaacs for encrypted Blu Ray
Date: Thu, 20 Jun 2024 16:55:47 +0000
Message-ID: <63641.c2181143092@nixpkgs.nixlore.dev>
In-Reply-To: <63641@nixpkgs.nixlore.dev>
References: <63641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63641#issuecomment-2181143092
X-GitHub-Login: alisonjenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also just tried to get bluray playback using the overlay suggestion here and put the keydb at: `~/.config/aacs/keydb.cfg` but when I try to play a bluray disc using VLC I get:

```
Blu-ray error:
Missing AACS configuration file!
Your input can't be opened:
VLC is unable to open the MRL 'bluray:///dev/sr0'. Check the log for details.
```
