From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 5.5.0.1 -> 8.10.76.2
Date: Thu, 02 Nov 2017 18:29:45 +0000
Message-ID: <31129.rc148622464@nixpkgs.nixlore.dev>
In-Reply-To: <31129.rc148616508@nixpkgs.nixlore.dev>
References: <31129@nixpkgs.nixlore.dev> <31129.rc148616508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31129#discussion_r148622464
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
> @@ -4,7 +4,7 @@
>  
>  let
>  
> -  version = "5.5.0.1";
> +  version = "8.10.76.2";

Sounds good.

However, 8.9.0.1 is now stable; it may outlive unstable versions in the 8.10.* series. Yet the feedback about it is hilarious:

> With the old version of skypeforlinux i didn't had any problems, when I updated it today, it started, but for some reason, after a few clicks, it goes to blank.

> After I downloaded the new version of Skype for Desktops I started getting advertisement popups.  How can I stop getting them?

> but how can I change my status ... I followed help but I cannot change the status ... no button

> I am just amazed at this haphazard, purely random changes you made, instead of trying to restore at least part of useful functionality from 4.3.

> Thank you Microsoft for continuing to work on Skype for Linux! I do appreciate the effort.
> With that said, I must say that screen sharing is still a huge issue! At least I have a button for it now, but unfortunately, it doesn't work out of the box.

https://answers.microsoft.com/en-us/skype/forum/skype_linux-skype_startms-skype_installms/the-new-skype-for-desktop-is-here/dba5e41b-126a-4221-9e28-e1266d235689
