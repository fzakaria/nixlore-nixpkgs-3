From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jenkins: Copy plugins as .jpi instead of .hpi
Date: Sat, 24 Aug 2019 22:46:32 +0000
Message-ID: <66124.c524586057@nixpkgs.nixlore.dev>
In-Reply-To: <66124@nixpkgs.nixlore.dev>
References: <66124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66124#issuecomment-524586057
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: the reason this is safe is because jenkins normalizes plugins to `.jpi` anyways. `.hpi` is deprecated and only supported for hudson compatibility. 

I've tested this on my jenkins instance without issue.
