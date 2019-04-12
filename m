From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: kernel: Add kernels with rt patchset
Date: Fri, 12 Apr 2019 16:05:39 +0000
Message-ID: <59268.c482630943@nixpkgs.nixlore.dev>
In-Reply-To: <59268@nixpkgs.nixlore.dev>
References: <59268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59268#issuecomment-482630943
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is essentially a patch on top of the regular releases, right? I'd be concerned if I can break these by updating the normal kernels.
I generally build and run the tests for the current LTS, latest and latest_hardened versions.
I would not want to have to check this whole suite of kernels for whether I may have broken them. 

I would prefer this only be available for the current versions of LTS and latest (same as the hardened kernels). You can always override the derivation locally if you want a different version.
