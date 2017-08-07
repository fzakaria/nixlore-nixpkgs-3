From: "alexandergall" <alexandergall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: fix build recipe
Date: Mon, 07 Aug 2017 15:32:45 +0000
Message-ID: <28007.c320697193@nixpkgs.nixlore.dev>
In-Reply-To: <28007@nixpkgs.nixlore.dev>
References: <28007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28007#issuecomment-320697193
X-GitHub-Login: alexandergall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding was that with the current `cloud-init`, `growpart` is not intended to be run from initrd. IIRC, that was necessary up to kernel 3.8. So, unless it is expected to work for old kernels, this should be a non-issue, but I admit that I don't know whether that's the case or whether this version of `growpart` actually still supports that method.
