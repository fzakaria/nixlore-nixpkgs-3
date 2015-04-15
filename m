From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: propagatedUserEnvPackages vs. propagatedUserEnvPkgs
Date: Wed, 15 Apr 2015 11:50:05 +0000
Message-ID: <776.c93348372@nixpkgs.nixlore.dev>
In-Reply-To: <776@nixpkgs.nixlore.dev>
References: <776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/776#issuecomment-93348372
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin Whereas every attribute in a derivation gets passed as environment variable to the builder, `passthru` variables are not, that's it. Hence it's used for further metadata for the derivation, that doesn't belong to the `meta` attribute.
