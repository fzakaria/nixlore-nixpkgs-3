From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ikiwiki test suite is broken
Date: Thu, 27 Aug 2015 13:35:01 +0000
Message-ID: <9473.c135430682@nixpkgs.nixlore.dev>
In-Reply-To: <9473@nixpkgs.nixlore.dev>
References: <9473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9473#issuecomment-135430682
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ImageMagick is a mandatory dependency; the test suite fails with an error if the module is missing.
