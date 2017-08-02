From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing nixops deployment when using `boot.initrd.network.ssh`
Date: Wed, 02 Aug 2017 10:24:38 +0000
Message-ID: <24727.c319632990@nixpkgs.nixlore.dev>
In-Reply-To: <24727@nixpkgs.nixlore.dev>
References: <24727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24727#issuecomment-319632990
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The right solution here is to have `deployment.keys` handle binary data. I haven't worked on it, though.
