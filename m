From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sat, 21 Mar 2015 23:06:31 +0000
Message-ID: <6883.c84468268@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84468268
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 I want to be able to have multiple versions of `kdelibs` in `nixpkgs` at one time so I can have `kdeApps_latest != kdeApps_stable`. If I can only have one `kdelibs` build, I either have to upgrade `kdeApps_stable` to the latest `kdelibs` when it comes out (defeating the purpose of having a stable collection) or I have to re-test everything when I move things from `kdeApps_latest` to `kdeApps_stable` (defeating the purpose of having `kdeApps_latest`). The important point is that everything in `kdeApps_stable` use only one `kdelibs` version, and likewise everything in `kdeApps_latest`.
