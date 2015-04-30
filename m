From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel hasn't updated in over 2 weeks
Date: Thu, 30 Apr 2015 16:41:23 +0000
Message-ID: <7589.c97873538@nixpkgs.nixlore.dev>
In-Reply-To: <7589@nixpkgs.nixlore.dev>
References: <7589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7589#issuecomment-97873538
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The very bad consequence of all this is the fact that most of development has now shifted to the staging branch, because X has been updated and now Y depends on the new X even if it's a minor update. We must kick staging more I believe. @edolstra ideas?

We have no binaries from staging: http://hydra.nixos.org/jobset/nixpkgs/staging
