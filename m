From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add frakti to run kubernetes pods in KVM
Date: Sat, 23 Sep 2017 19:07:24 +0000
Message-ID: <21966.c331663516@nixpkgs.nixlore.dev>
In-Reply-To: <21966@nixpkgs.nixlore.dev>
References: <21966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21966#issuecomment-331663516
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moretea I have a nix derivation for [runv](https://github.com/hyperhq/runv) and [hyperstart](https://github.com/hyperhq/hyperstart) that I'm trying to get workingas an alterantive docker runtime. I think especially hyperstart might be useful to provide a default kernel and initrd. If you are interested I will push my WIP branch next time I'm at my dev machine.
