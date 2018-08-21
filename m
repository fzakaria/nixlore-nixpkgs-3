From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: add upstream patch to revert jansson
Date: Tue, 21 Aug 2018 09:30:24 +0000
Message-ID: <45409.c414612513@nixpkgs.nixlore.dev>
In-Reply-To: <45409@nixpkgs.nixlore.dev>
References: <45409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45409#issuecomment-414612513
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth I agree. This patch actually contains multiple reverts from upstream master combined into a single large (>2500 line) patch file. I don't think we should do this. 

I'd rather revert to 4.5.0 and wait for the next release. AFAIK there was nothing wrong with 4.5.0.

cc @LNL7 @pikajude
