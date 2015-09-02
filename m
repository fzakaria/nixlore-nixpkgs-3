From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add pkgconfig as a runtime dependency
Date: Wed, 02 Sep 2015 13:04:50 +0000
Message-ID: <9604.c137067694@nixpkgs.nixlore.dev>
In-Reply-To: <9604@nixpkgs.nixlore.dev>
References: <9604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9604#issuecomment-137067694
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or maybe put it in propagatedBuildInputs, given that Wand-config ecc. should be used only when building stuff.

I see, I encountered this problem when trying to build PHP ImageMagick extension so maybe `propagatedBuildInputs` is a better choice in such case?
