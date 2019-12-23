From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi doesn't display hicolor icons
Date: Mon, 23 Dec 2019 02:19:14 +0000
Message-ID: <76196.c568330730@nixpkgs.nixlore.dev>
In-Reply-To: <76196@nixpkgs.nixlore.dev>
References: <76196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76196#issuecomment-568330730
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied over `/usr/share/icons/hicolor/index.theme` from my Arch machine to `~/.local/share/icons/hicolor/index.theme` as a workaround, and the icons load as expected:

![rofi_000](https://user-images.githubusercontent.com/382041/71331539-a5328280-2500-11ea-8912-d4989b6c62ee.png)
