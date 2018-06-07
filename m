From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Thu, 07 Jun 2018 19:58:49 +0000
Message-ID: <39580.c395545795@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#issuecomment-395545795
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My idea is that plethora of configuration options can be integrated only if NixOS+IPFS ever takes into reality.

Hydra needs to build main version of packages. Build/test of custom options versions of packages need to be on the shoulders of users, build and tested on user machine, and then cache of that package and testing info shared to the main CI through IPFS. Something like that.

If package has custom options, but nobody uses some particular sets of them, what is the point to build and test all thet sets of options, until someone starts to use that particular sets.
