From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra OOM NixOS test failures
Date: Tue, 01 Dec 2015 18:52:25 +0000
Message-ID: <10828.c161061102@nixpkgs.nixlore.dev>
In-Reply-To: <10828@nixpkgs.nixlore.dev>
References: <10828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10828#issuecomment-161061102
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also there's the 3rd option: Ask on LKML whether the behaviour of the 9p kernel client is sane and if they'd be willing to fix/change that (e.g. by falling back to `vmalloc`).
