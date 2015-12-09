From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jekyll doesn't seem to work
Date: Wed, 09 Dec 2015 17:42:43 +0000
Message-ID: <11564.c163336070@nixpkgs.nixlore.dev>
In-Reply-To: <11564@nixpkgs.nixlore.dev>
References: <11564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11564#issuecomment-163336070
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

execjs is just a dispatcher to one of the compatible JavaScript engines but you need at least one. The nodejs-one is really the most stable in my experience.
