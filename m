From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] added flags/switches necessary to get openblas to compile on osx
Date: Tue, 19 May 2015 21:03:24 +0000
Message-ID: <7899.c103666840@nixpkgs.nixlore.dev>
In-Reply-To: <7899@nixpkgs.nixlore.dev>
References: <7899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7899#issuecomment-103666840
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I added my custom `gfortran` expression for darwin, and confirmed that I can build `openblas` using it. Let me know if this is an acceptable measure for the time being.
