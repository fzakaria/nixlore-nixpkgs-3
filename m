From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpd: Add patch to allow getpid syscall in seccomp filter.
Date: Sun, 02 Apr 2017 21:15:32 +0000
Message-ID: <24573.c291015680@nixpkgs.nixlore.dev>
In-Reply-To: <24573@nixpkgs.nixlore.dev>
References: <24573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24573#issuecomment-291015680
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't you anyways nowadays have systemd doing the seccomp thing instead of each app reimplementing the same thing (and poorly, as seems to be the case).
