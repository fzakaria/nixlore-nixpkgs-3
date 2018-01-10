From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CPU frequency is always pushed at max on NixOS
Date: Wed, 10 Jan 2018 19:35:27 +0000
Message-ID: <19757.c356712349@nixpkgs.nixlore.dev>
In-Reply-To: <19757@nixpkgs.nixlore.dev>
References: <19757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19757#issuecomment-356712349
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Depending on the scaling driver, one of these governors will be loaded by default:
ondemand: for AMD and older Intel CPU.
powersave: for Intel CPUs using the intel_pstate driver (Sandy Bridge and newer).

https://wiki.archlinux.org/index.php/CPU_frequency_scaling#Scaling_governors

But this issue is now resolved with https://github.com/NixOS/nixpkgs/pull/21423
