From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE5 Doesn't Exist
Date: Tue, 21 Feb 2017 13:20:45 +0000
Message-ID: <23041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23041
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently there is no such thing as KDE5, it is now

 - Frameworks
 - Plasma
 - Applications

each versioned separately. KDE is the community.

I was talking on IRC (#kde on freenode) and was asked to have the references to KDE4 and KDE5 fixed, as there is no KDE5 and it has not been called KDE4 in some time.

tosky provided these links:

 - https://dot.kde.org/2014/06/26/where-kde-going-part-1
 - https://dot.kde.org/2014/07/02/where-kde-going-part-2
 - http://tsdgeos.blogspot.cz/2014/08/kde-releases-in-future.html

and offered the following resources to help distros / packagers:

 - #kde-devel on freenode
 - this ML for distributions: https://mail.kde.org/mailman/listinfo/distributions
 - this ML for packagers and packaging issues: https://mail.kde.org/mailman/listinfo/kde-distro-packagers

and noted that we can register for pre-releases for Frameworks, Plasma, and Applications for pre-testing by filing a "sysadmin" ticket here: https://phabricator.kde.org/maniphest/task/edit/form/2/ (requires registration: https://identity.kde.org/index.php?r=registration/index) and providing evidence that you're coming from NixOS.

When we have a plan, we might want to stop by #kde-devel on Freenode and have them check it out.

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23041
