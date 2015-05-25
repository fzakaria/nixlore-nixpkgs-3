From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with lightdm
Date: Mon, 25 May 2015 10:59:14 +0000
Message-ID: <7902.c105205833@nixpkgs.nixlore.dev>
In-Reply-To: <7902@nixpkgs.nixlore.dev>
References: <7902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7902#issuecomment-105205833
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I think it must be some weird bug. Because I'm now able to login with lightdm 1.15.0. I was debugging which env variables the daemon passed to the child, seemed alright. Then suddenly I wasn't able to reproduce this probem anymore :(

Let's wait for lightdm 1.15 to hit the new unstable release, and I'l try to reproduce again.
