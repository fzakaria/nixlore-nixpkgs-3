From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-trollius status
Date: Sun, 10 Sep 2017 16:39:38 +0000
Message-ID: <29208.c328354766@nixpkgs.nixlore.dev>
In-Reply-To: <29208@nixpkgs.nixlore.dev>
References: <29208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29208#issuecomment-328354766
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of more general concern is that Trollius itself is deprecated:

Then its time to get rid of it. 

> oslo-messaging: the present version in nixpkgs (2.7.0) requires trollius

Our Oslo packages are outdated and broken. You can remove trollius, and simply mark dependents as broken.
