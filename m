From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.1.1 -> 2.3.2
Date: Thu, 31 May 2018 17:28:21 +0000
Message-ID: <41285.c393610312@nixpkgs.nixlore.dev>
In-Reply-To: <41285@nixpkgs.nixlore.dev>
References: <41285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41285#issuecomment-393610312
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests.nfs3 succeeds but tests.nfs4 fails. The failure is introduced by this PR and reproducible on my local machine.
