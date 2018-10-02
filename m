From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail --help doesn't work
Date: Tue, 02 Oct 2018 02:20:17 +0000
Message-ID: <43487.c426124731@nixpkgs.nixlore.dev>
In-Reply-To: <43487@nixpkgs.nixlore.dev>
References: <43487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43487#issuecomment-426124731
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch. 65eb3a590d8 was only merged to master, but not stable. This should work in 18.09 as it contains that commit. Closing as "fixed in new-stable".
