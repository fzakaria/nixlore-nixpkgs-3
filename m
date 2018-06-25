From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1password: fix sha256 hash
Date: Mon, 25 Jun 2018 18:01:44 +0000
Message-ID: <42539.c400041898@nixpkgs.nixlore.dev>
In-Reply-To: <42539@nixpkgs.nixlore.dev>
References: <42539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42539#issuecomment-400041898
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jb55 checking code signatures manually before merging would be a pain since each tarball needs to be unpacked first. It makes more sense to check the signature automatically during build. 
I give that a try in  #42580.
