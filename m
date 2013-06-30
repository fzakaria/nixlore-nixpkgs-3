From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newsbeuter: add expression
Date: Sun, 30 Jun 2013 01:02:25 +0000
Message-ID: <655.c20240077@nixpkgs.nixlore.dev>
In-Reply-To: <655@nixpkgs.nixlore.dev>
References: <655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/655#issuecomment-20240077
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across the same issue when I tried building on linux. There was a problem with the STFL library and I had to add in `gettext` (to get access to the `msgfmt` command). Should work now.
