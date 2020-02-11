From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Tue, 11 Feb 2020 18:13:22 +0000
Message-ID: <66528.c584775502@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-584775502
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh-oh. These bootstrap tools no work on SLES 11-SP4 `3.0.101-108.87-default` kernels:

```
Unpacking the bootstrap tools...
Patching the bootstrap tools...
FATAL: kernel too old
```
