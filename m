From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundle NixOS images we build with a channel pointing at the nixpkgs that built them
Date: Mon, 15 Jun 2015 13:50:57 +0000
Message-ID: <8340.c112078283@nixpkgs.nixlore.dev>
In-Reply-To: <8340@nixpkgs.nixlore.dev>
References: <8340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8340#issuecomment-112078283
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra ah, that's exactly it. I think we just need to factor out more common image-building code (something I've already been doing in a private branch), because the EC2 image doesn't get that and I didn't even realize it existed. I'll close this ticket and try to use a similar pattern, thanks!
