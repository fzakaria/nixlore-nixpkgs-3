From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: 2.3.1 -> 2.3.2 + fixed scmp_sys_resolver
Date: Tue, 28 Feb 2017 23:07:59 +0000
Message-ID: <23303.c283191114@nixpkgs.nixlore.dev>
In-Reply-To: <23303@nixpkgs.nixlore.dev>
References: <23303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23303#issuecomment-283191114
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the wrapProgram on `scmp_sys_resolver` :
>[demo@nixos:~/testbuild/libseccomp]$ ./result/bin/scmp_sys_resolver 95
>umask
