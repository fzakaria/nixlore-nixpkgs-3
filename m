From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: provide fallback for kernels with missing prlimit64
Date: Wed, 26 Feb 2020 20:24:58 +0000
Message-ID: <80961.c591625408@nixpkgs.nixlore.dev>
In-Reply-To: <80961@nixpkgs.nixlore.dev>
References: <80961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80961#issuecomment-591625408
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure that people will realize that. The presence of that patch would suggest (not unreasonably) that we're committed to supporting RHEL6.

If that is a concern, I could add a comment saying "This patch is maintained by @veprbl. If it gives you trouble to fill free to ping me, I'd be happy to help."
