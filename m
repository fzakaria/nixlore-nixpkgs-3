From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: Set TCP_CONG_CUBIC=yes to restore the default
Date: Mon, 06 Apr 2020 14:21:57 +0000
Message-ID: <81500.c609825561@nixpkgs.nixlore.dev>
In-Reply-To: <81500@nixpkgs.nixlore.dev>
References: <81500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81500#issuecomment-609825561
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Emantor thank you very much for your review! :)

@edolstra @nequissimus @dezgeg (`pkgs/os-specific/linux/kernel/common-config.nix`) and
@fpletz @aszlig (network related topics?): Could one of you maybe give this a quick look?

My main motivation for this PR is to stick to the upstream default. I didn't have a closer look at benchmarks (which is probably difficult anyway as this depends a lot on the setup, usage, and goals (e.g. latency vs. speed)). But for a normal user this change should be completely transparent. If desired I could also write a release notes entry, I'm just not sure if this change is that relevant.
