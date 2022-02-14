From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE / KOrganizer Dependencies Missing
Date: Mon, 14 Feb 2022 23:24:12 +0000
Message-ID: <38887.c1039676039@nixpkgs.nixlore.dev>
In-Reply-To: <38887@nixpkgs.nixlore.dev>
References: <38887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38887#issuecomment-1039676039
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is frustrating. I just want to use the KDE PIM suite in peace.

```
$ kmail
QSocketNotifier: Can only be used with threads started with QThread
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
We have an error during reading password  "Entry not found"
org.kde.pim.akonadicore: Job error:  "" for collection: QVector()
org.kde.pim.akonadicore: Job error:  "" for collection: QVector()
org.kde.pim.messagelist: Failed to load tags  ""
org.kde.pim.mailcommon: failed to retrieve tags  ""
```

Does the above contain any hint explaining why Akonadi fails to run properly?
