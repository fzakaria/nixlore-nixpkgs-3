From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos containers: use scopedImport
Date: Tue, 06 Oct 2015 20:57:41 +0000
Message-ID: <10258.c145998613@nixpkgs.nixlore.dev>
In-Reply-To: <10258@nixpkgs.nixlore.dev>
References: <10258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10258#issuecomment-145998613
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Already made patches to use `scopeImport` within the module system.  Even if these patches were interesting, I also think they were probably too complicated and I did not had a clear test case in mind to agree or disagree on it.

Can you detail the use case you have in mind?  Is this to replace nixpkgs, nixos, others within a container?
