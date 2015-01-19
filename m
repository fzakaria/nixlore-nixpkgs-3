From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service improvements
Date: Mon, 19 Jan 2015 15:58:25 +0000
Message-ID: <5846.c70516489@nixpkgs.nixlore.dev>
In-Reply-To: <5846@nixpkgs.nixlore.dev>
References: <5846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5846#issuecomment-70516489
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arno01 we can think of it. It's certainly an improvement over the previous `Restart=no` default. It's so dependent on the target the system, that after all you can change those values. It's not that we can decide a good value for every system, as this is mainly an hack for a more graceful failure by default.

I have no strong opinion on this, except that 10s is too much.
