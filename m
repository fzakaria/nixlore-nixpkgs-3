From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Thu, 30 Aug 2018 20:57:40 +0000
Message-ID: <45727.c417464739@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-417464739
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No. I repeat: the fact that libseccomp was made optional on Linux is only due to libseccomp not having support for RISC-V yet. 

@dezgeg It is fine to conceive of `libseccomp` not as an optional dependency, but required one under exactly those circumstances, as you say. If so, then I agree as one would make the package just as its done in this PR. So I see two different concepts expressed in code, rather than the same concept expressed in two different ways.
