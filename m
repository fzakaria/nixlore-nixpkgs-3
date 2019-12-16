From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go static compilation is broken
Date: Mon, 16 Dec 2019 09:43:56 +0000
Message-ID: <15399.c565983229@nixpkgs.nixlore.dev>
In-Reply-To: <15399@nixpkgs.nixlore.dev>
References: <15399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15399#issuecomment-565983229
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there are no C dependencies, the easiest is to `export CGO_ENABLE=0` and bypass the glibc entirely.
