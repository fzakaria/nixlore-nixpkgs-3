From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Mon, 26 Mar 2018 21:36:48 +0000
Message-ID: <36978.c376320117@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-376320117
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`selinux_init_load_policy` seems to enable selinux globally: 
https://github.com/systemd/systemd/blob/master/src/core/selinux-setup.c#L81
