From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql and mariadb are bloated, probably due to static linking
Date: Sun, 04 Oct 2015 10:25:56 +0000
Message-ID: <172.c145334123@nixpkgs.nixlore.dev>
In-Reply-To: <172@nixpkgs.nixlore.dev>
References: <172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172#issuecomment-145334123
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is bloated, because all the binaries are kind of statically linked. They are dynamic, but the build process include something static into them. The binaries are huge, while they could be much smaller.

I've tried to investigate but cmake burns my mind.
