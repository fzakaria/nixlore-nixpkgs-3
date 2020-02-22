From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.3.115 -> 1.3.118
Date: Sat, 22 Feb 2020 01:13:33 +0000
Message-ID: <80592.c589899546@nixpkgs.nixlore.dev>
In-Reply-To: <80592@nixpkgs.nixlore.dev>
References: <80592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80592#issuecomment-589899546
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be handling the backport commits to the 20.03 (soon to be) stable branch, though I invite you to ask for a backport, or provide a backport PR for the stable branch for your next Brave PRs. Brave is a browser, browsers are one of the prime attack surface on a computer, it is important to keep them up-to-date in stable branches. (19.09 would need it too, in theory, but would need a bunch more backport commits to be handled.)

The manual [has some information pertaining to backports](https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches). Though don't hesitate to ask, either in the main PR, discourse, IRC, if you have any questions about the backports process!
