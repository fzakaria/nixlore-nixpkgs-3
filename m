From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picom: add withDebug option
Date: Fri, 01 Jan 2021 13:24:04 +0000
Message-ID: <85490.c753316094@nixpkgs.nixlore.dev>
In-Reply-To: <85490@nixpkgs.nixlore.dev>
References: <85490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85490#issuecomment-753316094
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @SuperSandro2000 Ok, I can do that. Is there a particular reason why? Is the formatting by `nixpkgs-fmt` bad in general (or in this case particular) and shouldn't be used?
> 
> Reformatting a file while changing inputs makes it really hard to review because I cannot spot the difference easily. For new packages it is great as long as you do not have to many inputs.

@SuperSandro2000 But they are already two separate commits exactly for that reason so that you can check the commits separately. Isn't that sufficient? Would you rather have two separate PRs?
