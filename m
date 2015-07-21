From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak_client has no .desktop file
Date: Tue, 21 Jul 2015 05:47:38 +0000
Message-ID: <8858.c123170102@nixpkgs.nixlore.dev>
In-Reply-To: <8858@nixpkgs.nixlore.dev>
References: <8858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8858#issuecomment-123170102
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which package are you referring to? Neither the Linux "Client amd64 3.0.16" nor "Client x86 3.0.16" packages (which are used by the nixpkgs package) contain a ts3icon.png file.

***Btw, if you have an issue/PR related to a specific package then it's best to mention the package maintainer in your issue so that they receive a notification. You can find maintainer/s by searching for the package in the git repo. (also lib/maintainers.nix has a map from nixpkgs maintainer name to email which can help if github account name is different from name in nixpkgs)
