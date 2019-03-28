From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsq: 0.3.5 -> 1.1.0, add nixos/nsq
Date: Thu, 28 Mar 2019 17:07:40 +0000
Message-ID: <57913.c477686952@nixpkgs.nixlore.dev>
In-Reply-To: <57913@nixpkgs.nixlore.dev>
References: <57913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57913#issuecomment-477686952
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take a look at NixOS/rfcs#42. With the approach described there, the implementation of this will be simplified and also get correct merging behavior (`recursiveUpdate` doesn't merge correctly).
