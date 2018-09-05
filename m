From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtkeychain: Fixes Qt4 build.
Date: Wed, 05 Sep 2018 07:28:40 +0000
Message-ID: <46085.c418628069@nixpkgs.nixlore.dev>
In-Reply-To: <46085@nixpkgs.nixlore.dev>
References: <46085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46085#issuecomment-418628069
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for spotting and fixing this. 

>  I won't be mad, possibly glad if instead we remove the Qt4 attribute of qtkeychain.

That would require us to adapt the dead and broken `tomahawk` (waste of time), or drop that as well. 
Let's merge this for now and consider dropping both `tomahawk` and `qtkeychain` from master in the future.
