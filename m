From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 Doesn't Exist
Date: Tue, 21 Feb 2017 17:01:17 +0000
Message-ID: <23041.c281407038@nixpkgs.nixlore.dev>
In-Reply-To: <23041@nixpkgs.nixlore.dev>
References: <23041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23041#issuecomment-281407038
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but there is no "kde5", and it would be really confusing to move everything in that basket. Having the support from distributions is crucial. Also, from a technical point of view,KDE Applications has still kdelibs4- and Frameworks-based applications for the next 9 months. So I would suggest to really use a unified kde.* namespace if you want to go that way. Otherwise please use kdeframeworks5, kdeplasma5.*, etc.

Currently we have `kde5.frameworks`, `kde5.applications`, and `kde5.plasma`. I'm sorry if this is not clear enough. I did this at the behest of our benevolent overlord, @edolstra. If this were a trademark issue, on the other hand...
