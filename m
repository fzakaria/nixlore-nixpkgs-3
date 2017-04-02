From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpd: Add patch to allow getpid syscall in seccomp filter.
Date: Sun, 02 Apr 2017 19:47:52 +0000
Message-ID: <24573.c291010066@nixpkgs.nixlore.dev>
In-Reply-To: <24573@nixpkgs.nixlore.dev>
References: <24573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24573#issuecomment-291010066
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to also add fcntl and setsockopt, it works for me. I didn't test on i686 though only x86_64.
