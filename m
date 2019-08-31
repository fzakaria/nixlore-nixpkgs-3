From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libclc: 2017-11-29 -> 2019-06-09
Date: Sat, 31 Aug 2019 17:16:11 +0000
Message-ID: <62890.c526849063@nixpkgs.nixlore.dev>
In-Reply-To: <62890@nixpkgs.nixlore.dev>
References: <62890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62890#issuecomment-526849063
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why it's trying to build for aarch64.  The targets libclc lists as supported are all NVIDIA and AMD GPU architectures.  Is there a way to find out whether the current libclc used to build on aarch64?  (It certainly doesn't now - it does not build on anything.)
