From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add pkgconfig as a runtime dependency
Date: Thu, 03 Sep 2015 00:14:14 +0000
Message-ID: <9604.c137278523@nixpkgs.nixlore.dev>
In-Reply-To: <9604@nixpkgs.nixlore.dev>
References: <9604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9604#issuecomment-137278523
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, you likely want to have pkgconfig during the extension build anyway, so why not add it in there explicitly. It isn't perfect, but that approach doesn't add pkgconfig to runtime closure.

That's what I did first, but as it seemed to be an ImageMagick problem, it felt more natural to fix it in ImageMagick.

I will add `pkgconfig` to  the php extension `buildInputs` for now.

Thanks all for the feedback!
