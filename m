From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glava: version information not available at command line
Date: Tue, 12 Mar 2019 21:06:30 +0000
Message-ID: <57483.c472181127@nixpkgs.nixlore.dev>
In-Reply-To: <57483@nixpkgs.nixlore.dev>
References: <57483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57483#issuecomment-472181127
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it is suppose to be unknown, since we don't keep the `.git` directory [1]. Though a simple patch otherwise.

[1] https://github.com/wacossusca34/glava/blob/master/Makefile#L74
