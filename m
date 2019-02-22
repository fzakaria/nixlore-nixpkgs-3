From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Fri, 22 Feb 2019 18:20:39 +0000
Message-ID: <53120.c466495072@nixpkgs.nixlore.dev>
In-Reply-To: <53120@nixpkgs.nixlore.dev>
References: <53120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53120#issuecomment-466495072
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@artemist in fact, I was planning on abandoning `cfg.package`, and instead just have switches for hardening and extension pack, easing some parts of the wrapper to solve https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-365070156.

Unfortunately, I never found the time to polish that up, and probably won't get to that until 19.03 branch-off. I'm also not sure if we can fix virtualbox 6 until then either.

Maybe better stick with virtualbox 5 for 19.03? On the other hand, how much do people rely on virtualbox on i686?
