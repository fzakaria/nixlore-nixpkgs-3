From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting systemd-logind kills x server
Date: Wed, 27 Sep 2017 20:21:39 +0000
Message-ID: <29579.c332643551@nixpkgs.nixlore.dev>
In-Reply-To: <29579@nixpkgs.nixlore.dev>
References: <29579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29579#issuecomment-332643551
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92's patch is what @zimbatm and I discussed last Sunday as well. I think it's probably the correct solution. I had wanted to investigate what issues a never-restarted logind would cause. The linked commit message says it's OK so +1 from me.
