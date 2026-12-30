From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskopen: 2.0.3 -> 2.0.3-unstable-2026-05-21
Date: Wed, 30 Dec 2026 13:02:55 +0000
Message-ID: <604436.c8221746562@nixpkgs.nixlore.dev>
In-Reply-To: <604436@nixpkgs.nixlore.dev>
References: <604436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604436#issuecomment-8221746562
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230130255.QSCKF_KM1_0zpinFC80mNGmUBkecgfJaS812I9pXvss@z>

Hello @cbrxyz 
Since you are the last person that updated this package, would you mind reviewing this PR ?

As said, the part I’m not sure about is the `lock.json` : I had to force dependency versions to generate it with `nim_lk`. 

A reproducible script to generate the lockfile would be better, but using the one I generated would allow to unbreak this package, and taskopen doesn’t have frequent updates.
