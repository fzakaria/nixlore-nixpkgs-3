From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses apps get displayed incorrectly
Date: Thu, 14 Sep 2017 10:55:05 +0000
Message-ID: <29355.c329447153@nixpkgs.nixlore.dev>
In-Reply-To: <29355@nixpkgs.nixlore.dev>
References: <29355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29355#issuecomment-329447153
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build mutt with the ncurses version rolled back right now... still building though. Not sure whether `xfce4-terminal` (what I use) causes this or whether it is caused by `ncurses`... I can at least see the same issues in `xterm` with `bmon`

---

Cannot build `mutt` (without building forever) because of what I reported in https://github.com/NixOS/nixpkgs/issues/29368
