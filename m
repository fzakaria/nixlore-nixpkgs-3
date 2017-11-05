From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add new top-level package set for headless packages
Date: Sun, 05 Nov 2017 22:00:42 +0000
Message-ID: <29283.c342009380@nixpkgs.nixlore.dev>
In-Reply-To: <29283@nixpkgs.nixlore.dev>
References: <29283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29283#issuecomment-342009380
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you all think about https://github.com/NixOS/nixpkgs/pull/29283/files#r138730857 ? I'd use a very similar approach for providing example nixpkgs instantiations for cross compilation, which many of you had asked for. The key is to `//` it in, not use the fixed point, because we *don't* want other packages depending on these "demo imports".

(_edit_ relented in https://github.com/NixOS/nixpkgs/pull/42874)
