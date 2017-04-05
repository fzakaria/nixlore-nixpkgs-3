From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: fix build on darwin
Date: Wed, 05 Apr 2017 09:13:09 +0000
Message-ID: <24559.c291801846@nixpkgs.nixlore.dev>
In-Reply-To: <24559@nixpkgs.nixlore.dev>
References: <24559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24559#issuecomment-291801846
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin correct- had I known about `cc.isClang` function I would have used it to guard patch- don't know if X11 failure is due to clang or darwin though. Thanks.
