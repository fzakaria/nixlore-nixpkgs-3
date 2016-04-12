From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyxml: darwin compatibility
Date: Tue, 12 Apr 2016 22:40:43 +0000
Message-ID: <14375.c209133231@nixpkgs.nixlore.dev>
In-Reply-To: <14375@nixpkgs.nixlore.dev>
References: <14375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14375#issuecomment-209133231
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can sympathize with ignoring travis; as far as I can tell, the long term plan is to replace it with hydra, which should improve things immensely.

My comment about rebuilding affected packages had more to do with identifying breaking changes. I'm trying to limit the amount of stuff I rebuild locally, so it makes it much easier for me to merge things if the contributor can attest to having rebuilt affected packages successfully. I also own a small laptop, though, so I can certainly understand wanting to limit rebuilds, but it also means your PRs might end up lingering for longer than they ought to.
