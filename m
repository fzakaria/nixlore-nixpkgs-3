From: "daravi" <daravi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compiling Cuda >=9.2 fails, because of hardening flags
Date: Fri, 16 Oct 2020 18:37:12 +0000
Message-ID: <83348.c710395456@nixpkgs.nixlore.dev>
In-Reply-To: <83348@nixpkgs.nixlore.dev>
References: <83348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83348#issuecomment-710395456
X-GitHub-Login: daravi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened a ticket on LLVM about this (came across the same issue while building TensorFlow with Cuda enabled):
https://bugs.llvm.org/show_bug.cgi?id=47869
