From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/krb5: complete rewrite
Date: Wed, 04 Oct 2017 06:23:27 +0000
Message-ID: <30014.c334060824@nixpkgs.nixlore.dev>
In-Reply-To: <30014@nixpkgs.nixlore.dev>
References: <30014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30014#issuecomment-334060824
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests looks ok, but maybe launching a vm is not necessary. @Profpatsch do you have a better idea here?

For service modules it’s kind of hard to test the correct functionality without a NixOS VM. :)
If you want to test just the executable though, that could be done. Of course one can also mix.
