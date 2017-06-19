From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackage_{3.4,3.5,3.7,3.8,3.9}: fix output of llvm-config
Date: Mon, 19 Jun 2017 14:32:02 +0000
Message-ID: <26713.c309457849@nixpkgs.nixlore.dev>
In-Reply-To: <26713@nixpkgs.nixlore.dev>
References: <26713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26713#issuecomment-309457849
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this is only a mass rebuild on aarch64, so it could probably go to master directly.  (mesa is using 4.x elsewhere)
