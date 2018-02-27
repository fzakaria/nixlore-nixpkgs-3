From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.magic-wormhole: patch the call to 'locale'
Date: Tue, 27 Feb 2018 09:39:15 +0000
Message-ID: <35388.c368809342@nixpkgs.nixlore.dev>
In-Reply-To: <35388@nixpkgs.nixlore.dev>
References: <35388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35388#issuecomment-368809342
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Wouldn't it be enough to add glibc to propagatedBuildInputs in this case?
