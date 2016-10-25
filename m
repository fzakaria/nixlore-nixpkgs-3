From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] gnome3_22: call for testing
Date: Tue, 25 Oct 2016 18:18:58 +0000
Message-ID: <19081.c256120425@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081#issuecomment-256120425
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think several people are using gnome in nixos nowadays. Not everyone has
the energy to look into this pr. Doesn't mean there is low interest.

On Thursday 20 October 2016, Alexander Ried notifications@github.com
wrote:

> The updates ordered before "init gnome 3.22" are globally reachable and
> will _at least_ affect gnome3.20 which I didn't test at all and might
> affect other desktop stuff.
> In particular _pygobject_ and _gtkmm_'s versioning suggest they correlate
> to the gnome release.
> 
> The big problem is that the modules need updates that are probably not
> compatible with gnome3.20.
> Merging the gnome3.22 packages would be a good first step nevertheless to
> get binaries on hydra, maybe someone who was afraid of compiling everything
> will want to test the module updates then.
> 
> That being said, I have been using this branch since I filed the PR
> without real issues.
> I only made one big change since then and that is the update of GDM (from
> 3.14 (_!_) to the current version) that I left out initially.
> I occasionally pushed minor version updates that upstream released and
> that's about it.
> 
> This PR suggests that interest in gnome is very low, so I might as move my
> efforts to another topic.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/19081#issuecomment-255182390, or mute
> the thread
> https://github.com/notifications/unsubscribe-auth/AAdWmMvbYZvIW_TpOESVq03AcMsWFBK8ks5q161cgaJpZM4KKFp0
> .

## 

NixOS Linux http://nixos.org
