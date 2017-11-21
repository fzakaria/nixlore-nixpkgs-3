From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to enable enableOfficialBranding on Firefox?
Date: Tue, 21 Nov 2017 19:53:04 +0000
Message-ID: <31843.c346141832@nixpkgs.nixlore.dev>
In-Reply-To: <31843@nixpkgs.nixlore.dev>
References: <31843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31843#issuecomment-346141832
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin I agree with you re: selection; but I do not think that right now the biggest problem for an «average GNU/Linux desktop user» will be the icon mismatch. If anything, understanding the Nix model of the world and understanding when you do want and do not want to run GC is already a larger thing to learn.

@ttuegel if you do anything with their logo _in public_ (my scenario is very careful about the actual logo being only touched in private), they must take _some_ action (which can be publically demanding that you apply for a trademark license for your use case and granting this license as soon as you send them a detailed description of what you do and don't do).

In the Debian case both sides had their hands tied: Mozilla had their public offer policy (Debian backporting of the patches did violate the letter of this policy at the time of the story, and as you correctly point out ignoring the voilation was not an option), and Debian had their policy of not accepting special favours. And of course Debian did want to distribute the packages. At some point Mozilla did offer that Debian would publiush their specific Firefox patching and testing policy, and Mozilla would give the Debian project a project-specific license to use trademark as long as they follow their written policy (trusting Debian developers to apply the policy honestly). This grant would be non-transferrable (one can verify that a few large distributions do things as they claim to do, but not with unspecified number of downstream forks). Debian said that their policy forbids them to accept this, Mozilla correctly pointed out that they cannot rewrite their public offer quickly and they cannot ignore, so Iceweasel got shipped.

But, I do agree that if we want typical users to get Firefox logo out of the box (and not manually and deliberately tell a script that the logo they happen to want is just by chance Firefox logo), this would probably be trademark abuse, and Mozilla will react.
