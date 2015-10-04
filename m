From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: added libcxxabi workaround
Date: Sun, 04 Oct 2015 22:00:14 +0000
Message-ID: <10093.c145391935@nixpkgs.nixlore.dev>
In-Reply-To: <10093@nixpkgs.nixlore.dev>
References: <10093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10093#issuecomment-145391935
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yochai removing `libc++abi.so` helped me, not `libstdc++.so`.
