From: "thechitowncubs" <thechitowncubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Powertop no longer shows cpufreq_stats ( CPU_FREQ_STATS is turned off in kernel )
Date: Tue, 31 Mar 2020 18:29:29 +0000
Message-ID: <56102.c606796754@nixpkgs.nixlore.dev>
In-Reply-To: <56102@nixpkgs.nixlore.dev>
References: <56102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56102#issuecomment-606796754
X-GitHub-Login: thechitowncubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs to be patched to load the different modules of cpufreq based on CPU type.

It's less useful for managing CPU frequency in newer kernels.
