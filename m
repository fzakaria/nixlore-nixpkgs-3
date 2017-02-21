From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 Doesn't Exist
Date: Tue, 21 Feb 2017 17:09:47 +0000
Message-ID: <23041.c281409597@nixpkgs.nixlore.dev>
In-Reply-To: <23041@nixpkgs.nixlore.dev>
References: <23041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23041#issuecomment-281409597
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and offered the following resources to help distros / packagers:
> 
>     #kde-devel on freenode
>     this ML for distributions: https://mail.kde.org/mailman/listinfo/distributions
>     this ML for packagers and packaging issues: https://mail.kde.org/mailman/listinfo/kde-distro-packagers
> 
> and noted that we can register for pre-releases for Frameworks, Plasma, and Applications for pre-testing by filing a "sysadmin" ticket here: https://phabricator.kde.org/maniphest/task/edit/form/2/ (requires registration: https://identity.kde.org/index.php?r=registration/index) and providing evidence that you're coming from NixOS.

I'm subscribed to those mailing lists for... well, however long I've been packaging KDE 5 for NixOS.

Since we are a build-from-source distribution, I didn't see any reason to apply for pre-release access. If we wanted to, it would be simpler to `fetchgit` by tag anyway. 😜

As far as pre-release testing goes, the amount of time it usually takes me to patch the crap out of upstream's release is usually much longer than the pre-release window anyway, so unless I start tracking upstream Git during the development cycle, I don't see the point.

That's why we don't have Plasma 5.9, by the way: I can't get the desktop to load despite working on it since release day! But upgrading would be counterproductive anyway, since we want the Plasma 5.8 LTS release in *our* LTS release next month.

@grahamc Do you feel differently?
