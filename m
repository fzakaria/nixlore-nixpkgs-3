From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5: all menus gone after upgrade
Date: Sun, 03 Jun 2018 16:40:14 +0000
Message-ID: <41416.c394174556@nixpkgs.nixlore.dev>
In-Reply-To: <41416@nixpkgs.nixlore.dev>
References: <41416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41416#issuecomment-394174556
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I have this too for a long time.
I saw a bugreport that KDE does not ran `kbuildsycoca5` on login. That is in the process of fix by our guys.
There is number of bugreports around KDE can not find new path after update.
Probably it is a sign that we can talk to KDE team to have a global solution.

* KDE will not automatically update it's start menu #40915
* ksysguard desktop file does not have an Exec line #40916
* Application launcher menu is not updated #20776

##### Reliability
Plasma and KDE can not be reliable with that bugtracker workflow. Most of KDE problems I blame on that bug reporting, which is completely broken in KDE. Many people, like myself, reported there, but had a huge mixbag with that system. Many KDE devs don't even look there. 

Now GNOME switched to GitLab, and abandoned Bugzilla. I love KDE, but GNOME solved bugtracking problem in ruthless one shot migration. KDE can not jump for 10 years.

I do packaging in these days and already reported 3 bug reports to GNOME GitLab just yesterday, because it is right at hand in my workflow.

For me it is a miracle how KDE is so very stable despite that bug reporting is in coma. Maybe we can help them with our strengths, with technologies and automated testing.

...And since there work in progress to run tests on desktops and record visual GUI response... 8)
