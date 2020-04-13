From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrit: init at 2019-12-13
Date: Mon, 13 Apr 2020 09:27:39 +0000
Message-ID: <83739.r392047393@nixpkgs.nixlore.dev>
In-Reply-To: <83739@nixpkgs.nixlore.dev>
References: <83739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83739#pullrequestreview-392047393
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested, seems to work:
```
[nix-shell:~/.cache/nixpkgs-review/pr-83739]$ pyrit selftest
Failed to load Pyrit's OpenCL-core ('Failed to enumerate OpenCL-platforms (Unknown CLresult)').
Pyrit 0.5.1 (C) 2008-2011 Lukas Lueg - 2015 John Mora
https://github.com/JPaulMora/Pyrit
This code is distributed under the GNU General Public License v3+

Cores incorporated in the test:
CPUs:
#1:  'CPU-Core (SSE2/AES)'
#2:  'CPU-Core (SSE2/AES)'
#3:  'CPU-Core (SSE2/AES)'
#4:  'CPU-Core (SSE2/AES)'
GPUs:

Running selftest...

All results verified. Your installation seems OK
```

Reviewed-by: lassulus <lassulus@users.noreply.github.com>
