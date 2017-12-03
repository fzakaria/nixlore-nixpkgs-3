From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reboot -f takes ages, services don't exit, and ksoftirqd using lots of CPU.
Date: Sun, 03 Dec 2017 20:40:53 +0000
Message-ID: <32284.c348812716@nixpkgs.nixlore.dev>
In-Reply-To: <32284@nixpkgs.nixlore.dev>
References: <32284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32284#issuecomment-348812716
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely a kernel bug related to amdgpu.  Closing
