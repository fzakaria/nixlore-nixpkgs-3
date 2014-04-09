From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set allowUnfree to false by default
Date: Wed, 09 Apr 2014 04:58:05 +0000
Message-ID: <2134.c39928722@nixpkgs.nixlore.dev>
In-Reply-To: <2134@nixpkgs.nixlore.dev>
References: <2134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2134#issuecomment-39928722
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should also decide some rule that packages/modules should never use/check `allowUnfree`. If a user needs to enable this because he needs the nvidia binary driver, this should not mean packages decide to also include proprietary plugins automatically. 

IMHO this is just a simple toggle for users, which makes more stuff available.
If needed, we can create some `enableUnfreeFunctionalityByDefault` option, but I think this should be decided on a case-by-case basis.
