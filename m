From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect packages names or versions according to repology
Date: Wed, 09 Oct 2019 07:54:40 +0000
Message-ID: <68531.c539884238@nixpkgs.nixlore.dev>
In-Reply-To: <68531@nixpkgs.nixlore.dev>
References: <68531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68531#issuecomment-539884238
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think it makes sense to report outdated status in the `name` field. First, we would have to change the name of every `love` package when a new one is added. And second, it should be possible to determine the status by checking the set of tuples `pname * version`.
