From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.0.5 -> 1.0.7
Date: Thu, 31 May 2018 05:23:50 +0000
Message-ID: <40872.c393407742@nixpkgs.nixlore.dev>
In-Reply-To: <40872@nixpkgs.nixlore.dev>
References: <40872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40872#issuecomment-393407742
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests work in this PR because we ugly-patch the path to ```/etc/os-release``` which isn't available in the sandbox and I am using this on my side. Since the other PR came first, it really should be the one going in so I'll close this.
