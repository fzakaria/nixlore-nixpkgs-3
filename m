From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Liblapack atlas dependency optional
Date: Thu, 28 May 2015 20:18:27 +0000
Message-ID: <8042.c106584603@nixpkgs.nixlore.dev>
In-Reply-To: <8042@nixpkgs.nixlore.dev>
References: <8042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8042#issuecomment-106584603
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said, almost no other package combines two versions into the same build -- even at the cost of duplicating a lot of stuff. I believe it's okay to deviate from that convention if there are strong technical reasons to do so, but I don't feel like that's the case here. Personally, I'd rather have two separate expressions for liblapack. Just my 2 cents. Others may disagree and merge this patch as-is. I'm not strongly opposed to that.
