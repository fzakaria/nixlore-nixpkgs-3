From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tbs: install modules through modules_install
Date: Wed, 23 Dec 2026 10:33:43 +0000
Message-ID: <600927.c7989196819@nixpkgs.nixlore.dev>
In-Reply-To: <600927@nixpkgs.nixlore.dev>
References: <600927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600927#issuecomment-7989196819
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223103343.Wcdn5XAeyhH_nN0oMdVlig4sivTTtMm7sPS7yWAG6tI@z>

Maybe the helper should be a hook instead? Also, other packages should probably be switched to use it before we commit to a generic interface.
