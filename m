From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add rakudo & rakudo-star
Date: Sat, 29 Mar 2014 01:29:06 +0000
Message-ID: <2054.c38983014@nixpkgs.nixlore.dev>
In-Reply-To: <2054@nixpkgs.nixlore.dev>
References: <2054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2054#issuecomment-38983014
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rakudo build fails for me:

> fatal: unable to access 'https://github.com/perl6/nqp.git/': Couldn't resolve host 'github.com'
> Command failed (status 32768): git clone https://github.com/perl6/nqp.git nqp

Seems it's doing networking, did you test the build with chroot enabled?
