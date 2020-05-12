From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird U2F support doesn't work
Date: Tue, 12 May 2020 18:01:45 +0000
Message-ID: <87642.c627501668@nixpkgs.nixlore.dev>
In-Reply-To: <87642@nixpkgs.nixlore.dev>
References: <87642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87642#issuecomment-627501668
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should default hardware.u2f.enable to on, or just remove the toggle entirely. Does it increase closure size significantly?

It's literally just adding a single `libu2f-host` package.
