From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: use skopeo on the right platform
Date: Fri, 28 Jun 2019 13:17:52 +0000
Message-ID: <63865.c506730416@nixpkgs.nixlore.dev>
In-Reply-To: <63865@nixpkgs.nixlore.dev>
References: <63865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63865#issuecomment-506730416
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lets just get rid of the `pkgs` argument altogether. To make sure we're not making more mistakes like this. Because I assume the `./examples` stuff doesn't work either with cross compilation now; does it?
