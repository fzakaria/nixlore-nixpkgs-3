From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEMU segfault when a test VM is interactively started
Date: Fri, 11 Oct 2019 15:56:31 +0000
Message-ID: <69158.c541121724@nixpkgs.nixlore.dev>
In-Reply-To: <69158@nixpkgs.nixlore.dev>
References: <69158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69158#issuecomment-541121724
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo if you're on a default 19.09, there should be a coredump, available via `coredumpctl debug`. Could you post the backtrace here - it might be helpful.
