From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazaar doesn't work (cannot find SSL CA certificates)
Date: Fri, 15 Nov 2013 15:40:18 +0000
Message-ID: <1216.c28577914@nixpkgs.nixlore.dev>
In-Reply-To: <1216@nixpkgs.nixlore.dev>
References: <1216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1216#issuecomment-28577914
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman: Thanks, that worked.

But how can we eliminate the need for this manual step? Does bzr read some env var saying where to locate the CA certificates? Can we supply a default $out/etc/bazaar.conf?
