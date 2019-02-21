From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 2.4.3 -> 2.5.3.11470
Date: Thu, 21 Feb 2019 03:27:43 +0000
Message-ID: <56114.c465847813@nixpkgs.nixlore.dev>
In-Reply-To: <56114@nixpkgs.nixlore.dev>
References: <56114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56114#issuecomment-465847813
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you add the build into the version as one string, it will keep working.

Is it acceptable to become part of the derivation name (currently defined as `"owncloud-client-${version}"`), too, or would it have to be stripped out of that?
