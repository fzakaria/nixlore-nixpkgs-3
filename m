From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg package does not provide gpg program
Date: Sun, 08 Mar 2015 22:17:57 +0000
Message-ID: <6706.c77778104@nixpkgs.nixlore.dev>
In-Reply-To: <6706@nixpkgs.nixlore.dev>
References: <6706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6706#issuecomment-77778104
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That might create issues where programs who think they need gnupg-2 try to call `gpg2`. As long as it's common (as of https://www.gnupg.org/documentation/manuals/gnupg/Invoking-GPG.html) to name the binary in a gnupg-2 installation `gpg2`, we should stick to it
