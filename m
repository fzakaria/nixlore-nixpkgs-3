From: "tosky" <tosky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 Doesn't Exist
Date: Tue, 21 Feb 2017 17:24:12 +0000
Message-ID: <23041.c281414014@nixpkgs.nixlore.dev>
In-Reply-To: <23041@nixpkgs.nixlore.dev>
References: <23041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23041#issuecomment-281414014
X-GitHub-Login: tosky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages and git are different: you don't have translations apart from Frameworks.

Also, for naming, please please really switch to the non-versioned namespace if you use kde. People are confused by that and try to find a non-existing kde5. kde.frameworks5, kde.plasma5 and kde.applications (unversioned, it's mixed content) is fine though; same for the rest of applications ("KDE Applications" is a well defined released product, which does not include stuff like Kile, KMyMoney etc, which have their own independent schedule; I hope that they are handled in a separate namespace).
