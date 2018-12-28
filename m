From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] wget: disable feature responsible for CVE-2018-20483
Date: Fri, 28 Dec 2018 08:39:05 +0000
Message-ID: <52979.c450318183@nixpkgs.nixlore.dev>
In-Reply-To: <52979@nixpkgs.nixlore.dev>
References: <52979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52979#issuecomment-450318183
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling a feature that's on by default is maybe not such a good idea. I don't know how much people actually rely on this feature, and whether they would be surprised if, without notification, they wouldn't be getting any more extended attributes. Therefore, I think it would be better to backport the actual fix. I personally don't object to this proposed change though.
