From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell generic-builder: clean before configuring.
Date: Fri, 05 Aug 2016 20:12:18 +0000
Message-ID: <17439.c237951023@nixpkgs.nixlore.dev>
In-Reply-To: <17439@nixpkgs.nixlore.dev>
References: <17439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17439#issuecomment-237951023
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback on this. I've been using `filterSource` myself, but I was looking for a more general solution. In any case, I agree that maybe `./Setup.hs clean` is to agressive, considering @peti's comment.
