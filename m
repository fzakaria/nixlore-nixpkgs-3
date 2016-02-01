From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine unstable: 1.9.1 -> 1.9.2
Date: Mon, 01 Feb 2016 19:10:43 +0000
Message-ID: <12730.c178134249@nixpkgs.nixlore.dev>
In-Reply-To: <12730@nixpkgs.nixlore.dev>
References: <12730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12730#issuecomment-178134249
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Staging needs to match unstable, because it's maintained as a patchset on top of the regular unstable sources. Thanks for the PR, @a1russell, I'll test build it. If the download/patch phase finishes, it should be alright.
