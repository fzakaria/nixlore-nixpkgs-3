From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Added extraEmulators option to chroot env.
Date: Tue, 30 May 2017 07:01:46 +0000
Message-ID: <26190.c304791783@nixpkgs.nixlore.dev>
In-Reply-To: <26190@nixpkgs.nixlore.dev>
References: <26190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26190#issuecomment-304791783
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why `extraEmulators`? You can add any package here, so it would make more sense to say `extraPkgs`. But then you have to be more specific and say (e.g. with a comment) where those extra packages are added to.
