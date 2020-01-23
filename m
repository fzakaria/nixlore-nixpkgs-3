From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia : added nvidia-persistenced
Date: Thu, 23 Jan 2020 02:07:54 +0000
Message-ID: <77054.c577472307@nixpkgs.nixlore.dev>
In-Reply-To: <77054@nixpkgs.nixlore.dev>
References: <77054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77054#issuecomment-577472307
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your machine is different. This is needed headless servers with embedded intel gpu and 4 or more gpus.
> […](#)
> On 22 January 2020 12:47:07 GMT+11:00, coreyoconnor ***@***.***> wrote: Works for me: nvidia-smi consistently reports both GPUs available ~~~ Tue Jan 21 17:46:14 2020 +-----------------------------------------------------------------------------+ | NVIDIA-SMI 440.44 Driver Version: 440.44 CUDA Version: 10.2 | |-------------------------------+----------------------+----------------------+ | GPU Name Persistence-M| Bus-Id Disp.A | Volatile Uncorr. ECC | | Fan Temp Perf Pwr:Usage/Cap| Memory-Usage | GPU-Util Compute M. | |===============================+======================+======================| | 0 Tesla K10.G1.8GB On | 00000000:05:00.0 Off | Off | | N/A 29C P8 17W / 117W | 0MiB / 4037MiB | 0% Default | +-------------------------------+----------------------+----------------------+ | 1 Tesla K10.G1.8GB On | 00000000:06:00.0 Off | Off | | N/A 37C P8 17W / 117W | 0MiB / 4037MiB | 0% Default | +-------------------------------+----------------------+----------------------+ +-----------------------------------------------------------------------------+ | Processes: GPU Memory | | GPU PID Type Process name Usage | |=============================================================================| | No running processes found | +-----------------------------------------------------------------------------+ ~~~ -- You are receiving this because you were mentioned. Reply to this email directly or view it on GitHub: [#77054 (comment)](https://github.com/NixOS/nixpkgs/pull/77054#issuecomment-576970220)
> -- Sent from my Android device with K-9 Mail. Please excuse my brevity.

I think you are confused. This is useful on any system using a nvidia GPU in a headless mode. As that is my system *and* this definitely resolves issues the requirements of "embedded intel gpu and 4 or more gpus" is incorrect. That would also be inconsistent with the documentation of nvidia-persistenced.
