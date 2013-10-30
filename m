From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit and other should raise and error if no sha256 or similar was specified
Date: Wed, 30 Oct 2013 12:48:44 +0000
Message-ID: <1140.c27385874@nixpkgs.nixlore.dev>
In-Reply-To: <1140@nixpkgs.nixlore.dev>
References: <1140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1140#issuecomment-27385874
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I thought you were referring to the `sha256` argument to fetchgit. Now it seems more like you're referring to the `rev` argument that specifies the _revision_ to fetch? If that is the case, then I agree, that argument shouldn't me missing indeed. Leaving the `sha256' argument blank, however, is useful sometimes (though we probably shouldn't do it in Nixpkgs).
