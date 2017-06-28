From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Meta refactor
Date: Wed, 28 Jun 2017 04:59:03 +0000
Message-ID: <22277.c311556734@nixpkgs.nixlore.dev>
In-Reply-To: <22277@nixpkgs.nixlore.dev>
References: <22277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22277#issuecomment-311556734
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I suppose the laziness is useful too, but mainly I want it because stdenv.generic is big and scary and this makes it less so :). I had some vague thoughts too about separating stdenv from `mkDerivation`, and this tidyness would make thinking about that easier.
