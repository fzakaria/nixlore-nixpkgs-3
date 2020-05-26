From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cycle detected in Darwin->Linux cross GCC
Date: Tue, 26 May 2020 10:36:12 +0000
Message-ID: <88213.c633946079@nixpkgs.nixlore.dev>
In-Reply-To: <88213@nixpkgs.nixlore.dev>
References: <88213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88213#issuecomment-633946079
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress: I got gcc to build, but building `hello` and `nix-copy-closure`ing it to my linux box results in this:

```
Inconsistency detected by ld.so: get-dynamic-info.h: 146: elf_get_dynamic_info: Assertion `info[DT_RUNPATH] == NULL' failed!
```
