From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyopenssl: 0.15.1 -> 16.0.0
Date: Fri, 12 Aug 2016 03:15:28 +0000
Message-ID: <17641.c239351937@nixpkgs.nixlore.dev>
In-Reply-To: <17641@nixpkgs.nixlore.dev>
References: <17641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17641#issuecomment-239351937
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do update service_identity. Its purpose, from their docs: "TL;DR: Use this package if you use pyOpenSSL and don’t want to be MITMed."

They dropped 2.6 and 3.3 support. Dunno if you need to flag that anywhere.
