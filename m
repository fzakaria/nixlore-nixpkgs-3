From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.7.0 -> 1.7.1
Date: Wed, 18 Dec 2019 12:14:00 +0000
Message-ID: <75860.c567007441@nixpkgs.nixlore.dev>
In-Reply-To: <75860@nixpkgs.nixlore.dev>
References: <75860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75860#issuecomment-567007441
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked release note says:
> This release includes several security fixes as well as a fix to a bug exposed by the security fixes. All previous releases of Synapse are affected. Administrators are encouraged to upgrade as soon as possible.

So yes, we have to backport this @Ma27.
