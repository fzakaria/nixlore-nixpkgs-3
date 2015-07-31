From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: set attribute isGNU = true
Date: Fri, 31 Jul 2015 14:57:17 +0000
Message-ID: <9066.c126718482@nixpkgs.nixlore.dev>
In-Reply-To: <9066@nixpkgs.nixlore.dev>
References: <9066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9066#issuecomment-126718482
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes and no. I did adopt & bump & patch the `ccache`package (and will continue to do so if needed), but don't use it through - and was careful not to change anything that I thought could affect - `stdenv`.

I don't (yet) feel qualified to review this. Sorry. Though I can't see how it could hurt.
