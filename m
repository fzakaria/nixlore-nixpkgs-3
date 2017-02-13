From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam_oath: require OATH and pam_unix credentials to be valid
Date: Mon, 13 Feb 2017 01:26:06 +0000
Message-ID: <22724.c279273754@nixpkgs.nixlore.dev>
In-Reply-To: <22724@nixpkgs.nixlore.dev>
References: <22724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22724#issuecomment-279273754
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc this is very nice test set, cheers.

I wouldn't hard code requisite, some people (like me :-) use some of those modules as alternative to password login and not two factor. I agree that two factor should be default one, but I would allow to chose the pam option. For example: `oath.pam-control = "require|requisite|optional|etc....". What do you think?
