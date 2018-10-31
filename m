From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgloader was removed without replacement
Date: Wed, 31 Oct 2018 21:11:10 +0000
Message-ID: <49478.c434849158@nixpkgs.nixlore.dev>
In-Reply-To: <49478@nixpkgs.nixlore.dev>
References: <49478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49478#issuecomment-434849158
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I hacked together a derivation that works without using this `lispPackages` madness.
I hope I can find time to upstream it with a pull request.

Until then and for the record here it is: https://gist.github.com/mguentner/a37d33185c6b85b9af01cdf4b6a8cdee
