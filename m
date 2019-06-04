From: "seirl" <seirl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use Software Heritage as a fallback download location
Date: Tue, 04 Jun 2019 12:54:32 +0000
Message-ID: <53653.c498659194@nixpkgs.nixlore.dev>
In-Reply-To: <53653@nixpkgs.nixlore.dev>
References: <53653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53653#issuecomment-498659194
X-GitHub-Login: seirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu It's technically possible, but it's not the intent of Software Heritage to mirror binaries. We won't filter them, but be aware that there are size restrictions that will apply. If it's for the exception rather than the norm (e.g, one package that vendors a small proprietary .so) it seems totally fine, but please don't use Software Heritage as a binary cache :-)

Cheers.
