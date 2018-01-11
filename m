From: "dufresnep" <dufresnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 file transfer notifications dissapeared
Date: Thu, 11 Jan 2018 15:04:36 +0000
Message-ID: <30281.c356960819@nixpkgs.nixlore.dev>
In-Reply-To: <30281@nixpkgs.nixlore.dev>
References: <30281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30281#issuecomment-356960819
X-GitHub-Login: dufresnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will try to summarize info I found, even if it did not helped me yet.

It does not seems that the transfer info come from Dolphin, but rather somehow by Plasma itself.

"But the KDE devs are planning to extend the functionality to many of the applications included in the KDE Applications software suite, such as Dolphin, which will display the file transfer progress in the Task Manager.", Jan 2016, from:
http://news.softpedia.com/news/kde-plasma-5-6-to-feature-unity-launcher-support-media-controls-in-task-manager-498766.shtml

The problem seems to exist for a long time and be relatively complex:
https://marc.info/?l=kfm-devel&m=146559488013309&w=2

The preceding thread goes to suggest a specific commit might have caused the problem:
http://commits.kde.org/plasma-desktop/e284e9dc17051f22d05985e218fa44ddaba78de5
Taken from:
https://marc.info/?l=kfm-devel&m=146547703910982&w=2

"Both the System Tray track and the Task manager progress need to be disabled before the window for the file transfer progress is available - earlier KDE"
https://forum.kde.org/viewtopic.php?f=224&t=135264#p361971
