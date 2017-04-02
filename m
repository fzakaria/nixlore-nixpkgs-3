From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpd: Add patch to allow getpid syscall in seccomp filter.
Date: Sun, 02 Apr 2017 18:47:40 +0000
Message-ID: <24573.c291006200@nixpkgs.nixlore.dev>
In-Reply-To: <24573@nixpkgs.nixlore.dev>
References: <24573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24573#issuecomment-291006200
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge yet, I found that it does not completely solve the problem. It works when I restart the ntpd service or from command line but it doesn't work when auto-starting on boot. There must be more system calls missing on the list.
