From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift doesn't work with geoclue location provider
Date: Wed, 05 Sep 2018 17:15:21 +0000
Message-ID: <45994.c418809696@nixpkgs.nixlore.dev>
In-Reply-To: <45994@nixpkgs.nixlore.dev>
References: <45994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45994#issuecomment-418809696
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need to turn on the geoclue service, the redshift module does that.

Redshift isn't whitelisted because there's no point, because it doesn't work. If the issue I linked to is fixed, then we could do that.
