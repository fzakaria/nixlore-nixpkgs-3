From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsigsegv tests fail with recent kernels
Date: Thu, 05 Feb 2015 15:23:33 +0000
Message-ID: <6028.c73063897@nixpkgs.nixlore.dev>
In-Reply-To: <6028@nixpkgs.nixlore.dev>
References: <6028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6028#issuecomment-73063897
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems fixed in 3.18.6:
"vm: make stack guard page errors return VM_FAULT_SIGSEGV rather than SIGBUS"
