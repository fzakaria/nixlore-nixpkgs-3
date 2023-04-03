From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: Strip bonus libraries
Date: Mon, 03 Apr 2023 12:31:57 +0000
Message-ID: <37056.c1494239172@nixpkgs.nixlore.dev>
In-Reply-To: <37056@nixpkgs.nixlore.dev>
References: <37056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37056#issuecomment-1494239172
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] libcrypt split in #181764
- [x] libpthread was merged into libc upstream, I think; e.g. see
  https://developers.redhat.com/articles/2021/12/17/why-glibc-234-removed-libpthread
