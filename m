From: "Th0rgal" <Th0rgal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please update typora to 0.9.80
Date: Fri, 29 May 2020 20:53:53 +0000
Message-ID: <76249.c636187665@nixpkgs.nixlore.dev>
In-Reply-To: <76249@nixpkgs.nixlore.dev>
References: <76249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76249#issuecomment-636187665
X-GitHub-Login: Th0rgal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I just noticed that the current version 0.9.73 is broken (download link at least), I'll update it to 0.9.9.33.2.

Edit: I just noticed that the url using the version is now broken ...for all versions.
We should replace the deb package:
https://www.typora.io/linux/typora_${version}_amd64.deb
by
https://typora.io/linux/Typora-linux-x64.tar.gz

Do you have a better idea?
