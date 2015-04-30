From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel hasn't updated in over 2 weeks
Date: Thu, 30 Apr 2015 17:04:44 +0000
Message-ID: <7589.c97882662@nixpkgs.nixlore.dev>
In-Reply-To: <7589@nixpkgs.nixlore.dev>
References: <7589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7589#issuecomment-97882662
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra nothing with the unstable channel but with delayed hydra builds in general. The staging branch is not merged into master since 6 weeks. I've just had a PR against the staging branch because of GNOME instead of master, and that's only a recent contribution.

No wonder there are many other updates in staging that should have gone to master instead but forced by the fact that a dependency has been updated only in staging.
