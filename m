From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-hardkernel: Init at 4.14.47-139
Date: Mon, 11 Jun 2018 05:41:47 +0000
Message-ID: <41782.c396127974@nixpkgs.nixlore.dev>
In-Reply-To: <41782@nixpkgs.nixlore.dev>
References: <41782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41782#issuecomment-396127974
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrew-d, no problem! :)

I saw there are such tricks in the other kernel .nix files as well. But, is it a little bit overkill? It doesn't really provide much useful abstracting power in this case, and I think it does make something simple harder to read. But I guess it's only small. I'm happy to change it if feelings are strong.
