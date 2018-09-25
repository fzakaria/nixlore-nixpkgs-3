From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Tue, 25 Sep 2018 09:11:38 +0000
Message-ID: <34409.c424265514@nixpkgs.nixlore.dev>
In-Reply-To: <34409@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#issuecomment-424265514
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji Ah, I just reverted it on master, you got to release-18.09 before me. I think we should fix the evaluation error before continuing on both branches.
