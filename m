From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: prune libtool files by default
Date: Mon, 10 Dec 2018 00:23:08 +0000
Message-ID: <51767.c445593834@nixpkgs.nixlore.dev>
In-Reply-To: <51767@nixpkgs.nixlore.dev>
References: <51767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51767#issuecomment-445593834
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bit out of my depth here but pushed an amended version that enables this by default. Kept the top-level `pruneLibtoolFiles` attribute on the principle it may have some out of tree uses.
Would appreciate a review here to make sure this is proper way to implement this, please feel free to (force) push to my branch if anything needs to be amended (I'm of course happy to apply any suggestions myself too).
