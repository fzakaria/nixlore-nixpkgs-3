From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Avoid using multiple KDE4 kdelibs versions at the same time.
Date: Sun, 22 Mar 2015 14:05:15 +0000
Message-ID: <6904.c84611796@nixpkgs.nixlore.dev>
In-Reply-To: <6904@nixpkgs.nixlore.dev>
References: <6904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6904#issuecomment-84611796
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in master as we discussed in #6883. `kde4` uses the updated `kdelibs` in `kdeApps_stable` by default. `kde4` is also parametrized so that `kdeApps_latest` is built with KDE 4 libraries using the correct version of `kdelibs`.
