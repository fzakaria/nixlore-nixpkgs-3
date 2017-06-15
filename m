From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03's nixStable can't be used to build 17.03
Date: Thu, 15 Jun 2017 21:36:38 +0000
Message-ID: <26600.c308872610@nixpkgs.nixlore.dev>
In-Reply-To: <26600@nixpkgs.nixlore.dev>
References: <26600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26600#issuecomment-308872610
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`SECCOMP_RET_TRACE` + `ptrace` could do the job: http://www.alfonsobeato.net/c/filter-and-modify-system-calls-with-seccomp-and-ptrace/ The only downside is, that it is architecture dependent. Proot requires quite some code to get this working.
