From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pin packages to python2
Date: Tue, 20 Sep 2016 19:03:31 +0000
Message-ID: <18203.c248400034@nixpkgs.nixlore.dev>
In-Reply-To: <18203@nixpkgs.nixlore.dev>
References: <18203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18203#issuecomment-248400034
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh That indeed looks nicer, but it seems that the `withPackages` function is relying on the deprecated `lib.closePropagation` function, and I would prefer not to add a new dependency on a deprecated function. I would try to rewrite it myself but I have no idea what `closePropagation` does, so for now I'd like to keep this as-is.
