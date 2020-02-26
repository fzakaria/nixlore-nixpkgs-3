From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: provide fallback for kernels with missing prlimit64
Date: Wed, 26 Feb 2020 17:52:33 +0000
Message-ID: <80961.c591556877@nixpkgs.nixlore.dev>
In-Reply-To: <80961@nixpkgs.nixlore.dev>
References: <80961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80961#issuecomment-591556877
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think what is likely to happen is they will, just like you, very rationally, realize that there is a possible solution of just nuking the patches.

I'm not sure that people will realize that. The presence of that patch would suggest (not unreasonably) that we're committed to supporting RHEL6.

Having said that I don't think it's a big issue in this specific case.
