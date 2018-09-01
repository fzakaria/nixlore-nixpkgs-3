From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE / KOrganizer Dependencies Missing
Date: Sat, 01 Sep 2018 14:54:08 +0000
Message-ID: <38887.c417864881@nixpkgs.nixlore.dev>
In-Reply-To: <38887@nixpkgs.nixlore.dev>
References: <38887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38887#issuecomment-417864881
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that following Mic92's suggestion to install kdeApplication.akonadi-mime in the environment.systemPackages fixes the Korganizer crashing issue when making calendar entries on my system too (18.03).  Doing so adds the following entries to /run/current-system/sw/share/mime/types:

application/x-vnd.akonadi.calendar.event
application/x-vnd.akonadi.calendar.freebusy
application/x-vnd.akonadi.calendar.journal
application/x-vnd.akonadi.calendar.todo
application/x-vnd.akonadi.collection.virtual
application/x-vnd.kde.contactgroup

Thanks for taking the time to figure out a solution Mic92!

John
