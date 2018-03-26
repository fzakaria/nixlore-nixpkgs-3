From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Mon, 26 Mar 2018 21:33:42 +0000
Message-ID: <36978.c376319267@nixpkgs.nixlore.dev>
In-Reply-To: <36978@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#issuecomment-376319267
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the systemd expression, we don't disable selinux. But we don't list `libselinux` (that's what I guess it would be) as build input either. So if we're lucky, just adding that may hopefully configure systemd with `+SELINUX`. I'll give that a try when I have time for a lengthy build...
