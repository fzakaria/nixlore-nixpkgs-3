From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkbashism: 2.0.0.2 -> 2.18.1
Date: Thu, 26 Apr 2018 15:25:19 +0000
Message-ID: <38102.c384682652@nixpkgs.nixlore.dev>
In-Reply-To: <38102@nixpkgs.nixlore.dev>
References: <38102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38102#issuecomment-384682652
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting
```
bash: ./result/bin/checkbashisms: cannot execute binary file: Exec format error
```
This is because the url now points to a tarball which needs to be unpacked.

Should we revert this change?
