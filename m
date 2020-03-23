From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: An Emacs package cannot have more than 17 dependencies
Date: Mon, 23 Mar 2020 19:41:08 +0000
Message-ID: <83230.c602815235@nixpkgs.nixlore.dev>
In-Reply-To: <83230@nixpkgs.nixlore.dev>
References: <83230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83230#issuecomment-602815235
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be that if two plugins depend on the same package it's simply included several times?
