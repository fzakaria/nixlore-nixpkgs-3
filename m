From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add rubyMinimal
Date: Sun, 22 Dec 2019 20:02:53 +0000
Message-ID: <75566.c568298725@nixpkgs.nixlore.dev>
In-Reply-To: <75566@nixpkgs.nixlore.dev>
References: <75566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75566#issuecomment-568298725
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do the machines you want to use this on otherwise have OpenSSL installed?

I don’t know, I also don’t know whether they have necessarily the same version of openssl that would come with rubyMinimal (projects are usually pinned to a wholly different pin of nixpkgs than the system closure).
