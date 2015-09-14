From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM autoLogin doesn't work
Date: Mon, 14 Sep 2015 08:40:50 +0000
Message-ID: <9843.c140001684@nixpkgs.nixlore.dev>
In-Reply-To: <9843@nixpkgs.nixlore.dev>
References: <9843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9843#issuecomment-140001684
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok turns out `AutomaticLogin` is faster than using `TimedLogin` with 0 seconds.
