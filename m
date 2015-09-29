From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolisp, ccl and sbcl improvements
Date: Tue, 29 Sep 2015 21:18:05 +0000
Message-ID: <10104.c144194134@nixpkgs.nixlore.dev>
In-Reply-To: <10104@nixpkgs.nixlore.dev>
References: <10104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10104#issuecomment-144194134
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand all this correctly, he didn't add the explicit `sbclBootstrap` parameter when removing `pkgs`, which is why it wouldn't work.
