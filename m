From: "eternaleye" <eternaleye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Always cross compile
Date: Wed, 09 May 2018 15:02:11 +0000
Message-ID: <21471.c387769496@nixpkgs.nixlore.dev>
In-Reply-To: <21471@nixpkgs.nixlore.dev>
References: <21471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21471#issuecomment-387769496
X-GitHub-Login: eternaleye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann: My experience on Exherbo has been that tests run just fine when build == host (build == run), and would likely run just fine any time host (run) is runnable (such as i686 or x32 on an x86_64 builder). That could be further expanded using `binfmt_misc` and qemu-user.
