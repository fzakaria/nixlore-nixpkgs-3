From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysam build fails: cython uses wrong python version
Date: Mon, 17 Feb 2020 15:09:46 +0000
Message-ID: <79548.c587038000@nixpkgs.nixlore.dev>
In-Reply-To: <79548@nixpkgs.nixlore.dev>
References: <79548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79548#issuecomment-587038000
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, a quick search returned: https://github.com/pysam-developers/pysam/pull/875 and https://github.com/pysam-developers/pysam/pull/868 so it might be that `pysam` `0.15.4` fixes all the issues here.
