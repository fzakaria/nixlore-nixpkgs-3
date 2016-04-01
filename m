From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avr-gcc-libc: binutils 2.25->2.26, gcc 4.8.4->5.3.0, avr-libc 1.8.1->2.0
Date: Fri, 01 Apr 2016 14:50:16 +0000
Message-ID: <14332.c204425353@nixpkgs.nixlore.dev>
In-Reply-To: <14332@nixpkgs.nixlore.dev>
References: <14332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14332#issuecomment-204425353
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ne0phyte Sorry, but please remove the `--silent` again. It's indeed a bit unfortunate that travis doesn't support longer build logs, but our primary CI system hydra does. And we do want to have that kind of verbosity.

Looks good otherwise. Will test this on some firmware later today.
