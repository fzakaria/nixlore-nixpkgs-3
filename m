From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sks: init at 1.1.6
Date: Sat, 26 Nov 2016 15:57:53 +0000
Message-ID: <20717.c263070713@nixpkgs.nixlore.dev>
In-Reply-To: <20717@nixpkgs.nixlore.dev>
References: <20717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20717#issuecomment-263070713
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a local sks NixOS module (running http://ice.mudshark.org:11371). 

There are 3 main issues:
 - initial setup (downloading dump, building KDB and PTree)
 - setting up proxies
 - running `sks db` and `sks recon`

I only really solved the running of `sks db` and `sks recon` with the module.
