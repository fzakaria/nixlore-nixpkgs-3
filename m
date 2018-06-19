From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable schedutil cpufreq governor in default kernel builds?
Date: Tue, 19 Jun 2018 15:13:41 +0000
Message-ID: <41003.c398435843@nixpkgs.nixlore.dev>
In-Reply-To: <41003@nixpkgs.nixlore.dev>
References: <41003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41003#issuecomment-398435843
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you on an intel cpu?
Adding intel_pstate=passive to the kernel commandline might help.
