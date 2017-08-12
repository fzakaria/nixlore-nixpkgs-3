From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3: Add C++ compiler support for distutils (on non gcc systems)
Date: Sat, 12 Aug 2017 12:42:49 +0000
Message-ID: <27649.c321978721@nixpkgs.nixlore.dev>
In-Reply-To: <27649@nixpkgs.nixlore.dev>
References: <27649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27649#issuecomment-321978721
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand your point of wanting to keep the interpreter as vanilla as possible.  As the motion in https://github.com/NixOS/nixpkgs/pull/27649#pullrequestreview-52419327 however was mostly: Applying the patch unconditionally will be less painful for darwin maintenance, I went with that approach instead. I think the patch failing to apply for a maintainer only testing on linux could be seen as a useful information. The 2.7-patch was actually incorporated by veprbl, I only copied the fix. I wouldn't mind re-adding the conditional again if you think there's more value the vanilla python interpreter on linux.
