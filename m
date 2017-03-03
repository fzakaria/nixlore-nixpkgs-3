From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcron-module: Add fcron user. Fixes #23320
Date: Fri, 03 Mar 2017 15:53:20 +0000
Message-ID: <23413.c283990720@nixpkgs.nixlore.dev>
In-Reply-To: <23413@nixpkgs.nixlore.dev>
References: <23413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23413#issuecomment-283990720
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would think it would be safer and package fails to compile ifbuser is set to root

Sent from my iphone

On Mar 3, 2017, 9:19 AM -0600, Joachim F. <notifications@github.com>, wrote:
>
> @joachifm commented on this pull request.
>
>
> In nixos/modules/services/scheduling/fcron.nix (https://github.com/NixOS/nixpkgs/pull/23413#discussion_r104173311):
>
> > @@ -105,6 +105,10 @@ in ]; environment.systemPackages = [ pkgs.fcron ]; + users.extraUsers.fcron = { + isNormalUser = true;
>
> Why does it need to be a normal user?
>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub (https://github.com/NixOS/nixpkgs/pull/23413#pullrequestreview-24995307), or mute the thread (https://github.com/notifications/unsubscribe-auth/AAHL7_KuGGn6_pjdyZf7Oh56xMf-UH70ks5riC-YgaJpZM4MRtou).
>
>
>
