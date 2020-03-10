From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folding@home: 6.02 -> 7.5.1
Date: Tue, 10 Mar 2020 15:56:17 +0000
Message-ID: <82192.c597164786@nixpkgs.nixlore.dev>
In-Reply-To: <82192@nixpkgs.nixlore.dev>
References: <82192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82192#issuecomment-597164786
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently debugging some folding issues:
```
15:55:14:WU01:FS00:Starting
15:55:14:WARNING:WU01:FS00:AS lowered CPUs from 15 to 14
15:55:14:WU01:FS00:Running FahCore: /nix/store/arcgrgdakzhwll6ngd2k6smjjp698j6z-fahclient-7.5.1/bin/FAHCoreWrapper /var/lib/private/foldingathome/cores/cores.foldingathome.org/v7/lin/64bit/avx/Core_a7.fah/FahCore_a7 -dir 01 -suffix 01 -version 705 -lifeline 4043 -checkpoint 15 -np 14
15:55:14:WU01:FS00:Started FahCore on PID 6029
15:55:14:WU01:FS00:Core PID:6033
15:55:14:WU01:FS00:FahCore 0xa7 started
15:55:15:WARNING:WU01:FS00:FahCore returned: FAILED_3 (255 = 0xff)
```
