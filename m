From: "mixmixmix" <mixmixmix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Powertop no longer shows cpufreq_stats ( CPU_FREQ_STATS is turned off in kernel )
Date: Tue, 04 Feb 2020 15:21:16 +0000
Message-ID: <56102.c581960222@nixpkgs.nixlore.dev>
In-Reply-To: <56102@nixpkgs.nixlore.dev>
References: <56102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56102#issuecomment-581960222
X-GitHub-Login: mixmixmix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for my ignorance. Does `modprobe cpufreq_stats failed` mean that powertop has no way of controlling CPU throttling and is therefore very limited in what it can tune? I have powertop setup on an old laptop with Nix and my battery life is significantly lower than reported by others with this model. 
Thanks
