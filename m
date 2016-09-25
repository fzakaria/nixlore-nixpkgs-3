From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update qemu (build without stack protection)
Date: Sun, 25 Sep 2016 23:47:18 +0000
Message-ID: <18954.c249454541@nixpkgs.nixlore.dev>
In-Reply-To: <18954@nixpkgs.nixlore.dev>
References: <18954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18954#issuecomment-249454541
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is one of those cases where enabling hardening flags for all gcc calls is not desirable. I'm not happy with disabling the stackprotector for all qemu code but we have to for now. :cry:
