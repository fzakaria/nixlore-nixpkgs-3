From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra OOM NixOS test failures
Date: Mon, 14 Dec 2015 12:39:15 +0000
Message-ID: <10828.c164426821@nixpkgs.nixlore.dev>
In-Reply-To: <10828@nixpkgs.nixlore.dev>
References: <10828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10828#issuecomment-164426821
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note also we're using `cache=writeback` for qemu tests, but [KVM tuning page](http://www.linux-kvm.org/page/Tuning_KVM) strongly suggests `cache=none`
