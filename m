From: "zeta-00" <zeta-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium not working with xmonad?
Date: Sat, 22 Feb 2020 02:19:30 +0000
Message-ID: <80749.c589907184@nixpkgs.nixlore.dev>
In-Reply-To: <80749@nixpkgs.nixlore.dev>
References: <80749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80749#issuecomment-589907184
X-GitHub-Login: zeta-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu 
ok, i did that but it threw the same error:
[zeta@nixos:/~]$ codium --verbose --log trace
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
[5374:0221/191851.563880:ERROR:sandbox_linux.cc(369)] InitializeSandbox() called with multiple threads in process gpu-process.
[main 2020-02-22T02:18:51.611Z] Error: ENOENT: no such file or directory, mkdir
[main 2020-02-22T02:18:51.613Z] Lifecycle#kill()

[zeta@nixos:/~]$
