From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-storage-python
Date: Mon, 21 Jan 2019 00:51:09 +0000
Message-ID: <54261.c455918861@nixpkgs.nixlore.dev>
In-Reply-To: <54261@nixpkgs.nixlore.dev>
References: <54261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54261#issuecomment-455918861
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to use `lib.optional`. However I realised that there's a dependency graph here and thankfully not mutually dependent. So there's going to be an order to these commits too.

Just a note `lib.optionals` allows a list of dependencies.
