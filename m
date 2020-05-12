From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.cmake: compile with _FILE_OFFSET_BITS=64 for 32-bit targets
Date: Tue, 12 May 2020 23:19:36 +0000
Message-ID: <87704.c627651031@nixpkgs.nixlore.dev>
In-Reply-To: <87704@nixpkgs.nixlore.dev>
References: <87704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87704#issuecomment-627651031
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.armv7l-hf-multiplatform.cmake` bootstraps just fine with this, but, I guess, I can't test it further without setting up qemu-user.
