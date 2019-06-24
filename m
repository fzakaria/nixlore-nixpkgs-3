From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpilight: fix build error
Date: Mon, 24 Jun 2019 23:31:41 +0000
Message-ID: <63670.c505219428@nixpkgs.nixlore.dev>
In-Reply-To: <63670@nixpkgs.nixlore.dev>
References: <63670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63670#issuecomment-505219428
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like patches better, because they break when they change the line of code which we patch. With `substituteInPlace` me might replace other future occurences of that string and we won't know when they have removed that string upstream.
