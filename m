From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use a NixOS module for generating the gdk-pixbuf loaders cache.
Date: Tue, 02 Apr 2019 19:41:23 +0000
Message-ID: <42562.c479166447@nixpkgs.nixlore.dev>
In-Reply-To: <42562@nixpkgs.nixlore.dev>
References: <42562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42562#issuecomment-479166447
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is another possibility but it might be confusing. Wrapping is also the only way to prevent impurities like https://github.com/NixOS/nixpkgs/issues/54278
