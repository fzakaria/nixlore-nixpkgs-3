From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gitolite: Make directory readable for the group
Date: Sat, 27 Jul 2019 18:24:20 +0000
Message-ID: <63668.c515703986@nixpkgs.nixlore.dev>
In-Reply-To: <63668@nixpkgs.nixlore.dev>
References: <63668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63668#issuecomment-515703986
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bake Glad to hear it works. The `Z` is not always required, but sometimes nice to have just in case:

> Recursively set the access mode, user and group ownership, and restore the SELinux security context of a file or directory if it exists, as well as of its subdirectories and the files contained therein (if applicable).

If you want to merge my changes into this PR please go ahead, otherwise I can open a PR from my branch and cc you in.
