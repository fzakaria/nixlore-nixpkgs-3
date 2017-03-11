From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcachegrind: init at 2017-02-25
Date: Sat, 11 Mar 2017 17:12:14 +0000
Message-ID: <23721.c285881629@nixpkgs.nixlore.dev>
In-Reply-To: <23721@nixpkgs.nixlore.dev>
References: <23721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23721#issuecomment-285881629
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although KCacheGrind has been ported to KDE 5 in 2014, it does not seem to have ever been released. The latest release, v16.12.3, is still for KDE 4.

It is based on kdelibs4, but that does not mean it is for KDE 4. Please use the version in KDE Applications 16.12. Upstream will update the package as necessary before they remove kdelibs4 in KDE Applications 17.12.
