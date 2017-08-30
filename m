From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hhvm: fix build
Date: Wed, 30 Aug 2017 18:12:46 +0000
Message-ID: <28695.c326074268@nixpkgs.nixlore.dev>
In-Reply-To: <28695@nixpkgs.nixlore.dev>
References: <28695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28695#issuecomment-326074268
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even on 3.21 - most recent upstream LTS release - patching for gcc6 is still required for the bundled re2 library. Only tested briefly with a simple CLI PHP script and a simple WordPress site.
