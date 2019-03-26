From: "Cogitri" <Cogitri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging gxi in NixOS
Date: Tue, 26 Mar 2019 17:01:41 +0000
Message-ID: <58227.c476748075@nixpkgs.nixlore.dev>
In-Reply-To: <58227@nixpkgs.nixlore.dev>
References: <58227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58227#issuecomment-476748075
X-GitHub-Login: Cogitri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, setting DESTDIR to an empty string makes it work, but it doesn't seem like that's being done for Fractal?
