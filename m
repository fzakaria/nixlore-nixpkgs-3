From: "joshuafcole" <joshuafcole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update arduino package from 1.0.6 to 1.6.5-r3
Date: Mon, 29 Feb 2016 05:22:48 +0000
Message-ID: <10047.c190047841@nixpkgs.nixlore.dev>
In-Reply-To: <10047@nixpkgs.nixlore.dev>
References: <10047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10047#issuecomment-190047841
X-GitHub-Login: joshuafcole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the slow response. I've been a bit swamped with work lately so haven't had time for my arduino and nix hobbies lately. I'm still interested in getting a newer arduino into nixpkgs, but, like @brodul, I solved the problems manually and have been using that. I unfortunately don't have the know-how in arduino's build process to avoid the package fetching step, and hosting it elsewhere and trying to circumvent it feels both fragile and shady. I took a quick look at @brodul's patch and don't see how that resolves @bjornfor's concern either (though if it does, fantastic!) If that's the case, I think he should be the one to get the credit for merging it into the mainline. If there's anything else I can do to help, please let me know.
