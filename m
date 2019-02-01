From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package typora in nixpkgs is broken now
Date: Fri, 01 Feb 2019 23:31:21 +0000
Message-ID: <55045.c459903878@nixpkgs.nixlore.dev>
In-Reply-To: <55045@nixpkgs.nixlore.dev>
References: <55045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55045#issuecomment-459903878
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`https://typora.io/linux/Typora-linux-x64.tar.gz` has no version in the url so it isn't stable.
The current url that is in use is `https://www.typora.io/linux/typora_${version}_amd64.deb` and the latest archive is fine.

In #54848 I noted that the current build was failing with 404 because they removed the old archive.

Perhaps we need to backport because that archive is gone.
