From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add python hook to enforce PEP420 namespace
Date: Tue, 17 Mar 2020 18:53:59 +0000
Message-ID: <82756.c600241009@nixpkgs.nixlore.dev>
In-Reply-To: <82756@nixpkgs.nixlore.dev>
References: <82756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82756#issuecomment-600241009
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the azure packages, some of the packages did install the `__init__.py`, some did not, so it was awkward to handle both the python2 pkgutil namespace, and the python3 implicit/native namespace
