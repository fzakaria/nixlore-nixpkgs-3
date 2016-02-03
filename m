From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.45 -> 7.47 and enable HTTP/2
Date: Wed, 03 Feb 2016 09:59:43 +0000
Message-ID: <12723.c179137689@nixpkgs.nixlore.dev>
In-Reply-To: <12723@nixpkgs.nixlore.dev>
References: <12723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12723#issuecomment-179137689
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added to staging as 0876a44 with some changes.

Note that a CVE is addressed in the release. I suppose we should just update curl on 15.09 as well (without adding HTTP/2).
