From: "tosky" <tosky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 Doesn't Exist
Date: Tue, 21 Feb 2017 14:03:51 +0000
Message-ID: <23041.c281352641@nixpkgs.nixlore.dev>
In-Reply-To: <23041@nixpkgs.nixlore.dev>
References: <23041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23041#issuecomment-281352641
X-GitHub-Login: tosky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but there is no "kde5", and it would be really confusing to move everything in that basket. Having the support from distributions is crucial. Also, from a technical point of view,KDE Applications has still kdelibs4- and Frameworks-based applications for the next 9 months. So I would suggest to really use a unified kde.* namespace if you want to go that way. Otherwise please use kdeframeworks5, kdeplasma5.*, etc.
