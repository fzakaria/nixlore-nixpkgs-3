From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] tree-wide: nixos: /var/run -> /run
Date: Wed, 19 Dec 2018 22:09:53 +0000
Message-ID: <51918.c448761788@nixpkgs.nixlore.dev>
In-Reply-To: <51918@nixpkgs.nixlore.dev>
References: <51918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51918#issuecomment-448761788
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @globin for the review. I reverted the changes that you mentioned.  That made me realize there are a number of changes in here that are just wrong or edge cases. I went through the changes again, removed anything that seemed fishy and committed them separately.

Let me know whether this makes more sense.

Also, it is good to note here that I have tried this for my local machine with nixos-rebuild, but I have not tried any of the modules individually.
