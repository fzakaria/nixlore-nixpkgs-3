From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex does't work if git is not in the path
Date: Wed, 29 Nov 2017 13:38:42 +0000
Message-ID: <32011.c347862643@nixpkgs.nixlore.dev>
In-Reply-To: <32011@nixpkgs.nixlore.dev>
References: <32011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32011#issuecomment-347862643
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could depend on a version of git-annex that has a wrapper script to configure $PATH in such a case. 

@dotlambda this is indeed a workable solution for #32167
