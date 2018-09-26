From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Wed, 26 Sep 2018 16:26:56 +0000
Message-ID: <47159.c424781982@nixpkgs.nixlore.dev>
In-Reply-To: <47159@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-424781982
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin cool we also now support updates :-)

Some remarks:

Will occ just happily skip in case no upgrades need to be done, or will the `nextcloud-setup` script fail on a restart without upgrades?

nextcloud saml seems to be an app not part of the base packages. Did you look at pecl-mcrypt linked in the issue, and whether this could be packaged for php 7.2 on nixos as well?

I didn't yet test sendmail, still have to do that.
