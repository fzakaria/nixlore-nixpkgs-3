From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecopcr: init at version 0.7.0
Date: Mon, 06 Feb 2017 15:04:19 +0000
Message-ID: <22409.c277709043@nixpkgs.nixlore.dev>
In-Reply-To: <22409@nixpkgs.nixlore.dev>
References: <22409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22409#issuecomment-277709043
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good! I rebased this into master in commit 78c052e91a3dceb9e13b1593031b2a12746eafff. I made two changes in the commit:

* I added `python27` as a build input, needed by the Python script.

* I changed the name field to `name = "ecopcr-0.8.0"`, to match the tarball name and generally lowercase package names are preferred.

Many thanks for your contribution!
