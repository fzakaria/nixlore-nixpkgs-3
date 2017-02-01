From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard doesn't work in Slim login manager
Date: Wed, 01 Feb 2017 21:39:34 +0000
Message-ID: <22352.c276790922@nixpkgs.nixlore.dev>
In-Reply-To: <22352@nixpkgs.nixlore.dev>
References: <22352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22352#issuecomment-276790922
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could reproduce this with slim. It is in fact due to https://github.com/NixOS/nixpkgs/commit/82bcfef109ecf58ac1503e4cab15ae53dd524f4b.
