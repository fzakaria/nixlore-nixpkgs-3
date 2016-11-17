From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: change default to 3.9
Date: Thu, 17 Nov 2016 13:44:16 +0000
Message-ID: <20461.c261249581@nixpkgs.nixlore.dev>
In-Reply-To: <20461@nixpkgs.nixlore.dev>
References: <20461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20461#issuecomment-261249581
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also discovered yesterday that removing the `--enable-dbm` flag will also fix one of the issues, that probably better then patching it.
