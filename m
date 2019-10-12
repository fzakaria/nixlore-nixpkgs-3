From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Duplicate entries on systemsettings with Plasma 5.16 (19.09)
Date: Sat, 12 Oct 2019 16:11:04 +0000
Message-ID: <71023.c541338782@nixpkgs.nixlore.dev>
In-Reply-To: <71023@nixpkgs.nixlore.dev>
References: <71023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71023#issuecomment-541338782
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same on `master`. Because you see this with a new user, my first hypothesis is that this is due to duplicate search paths. We know some Qt/KDE applications have duplicate search paths due to a limitation in `mkWrapper`.
