From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS tests are broken
Date: Sat, 14 Jul 2018 14:58:10 +0000
Message-ID: <43473.c405028640@nixpkgs.nixlore.dev>
In-Reply-To: <43473@nixpkgs.nixlore.dev>
References: <43473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43473#issuecomment-405028640
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you run the tests with 4.17.6, the same issue occurs.
It would seem that something is broken with ext4 in all the recent kernels then...
