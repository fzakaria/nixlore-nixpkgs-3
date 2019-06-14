From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tootle - has no icons , crash on startup after add account
Date: Fri, 14 Jun 2019 17:43:54 +0000
Message-ID: <63089.c502201837@nixpkgs.nixlore.dev>
In-Reply-To: <63089@nixpkgs.nixlore.dev>
References: <63089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63089#issuecomment-502201837
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing icon theme of your choice to `environment.systemPackages` (e.g. `gnome3.adwaita-icon-theme`) should fix that.

Regarding the crash do you see any errors if you run it in terminal?
