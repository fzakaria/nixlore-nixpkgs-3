From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "coqPackages.{ssreflect,mathcomp}: 1.6.1 -> 1.6.4"
Date: Wed, 08 Nov 2017 23:32:58 +0000
Message-ID: <31368.c342997270@nixpkgs.nixlore.dev>
In-Reply-To: <31368@nixpkgs.nixlore.dev>
References: <31368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31368#issuecomment-342997270
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged the original PR because things looked good and reverted to avoid build failures.

Let's just remove Coq 8.3 and 8.4... Then we can bring back the updated packages.

Note that there does seem to be something called `verasco` that depends on Coq 8.4
