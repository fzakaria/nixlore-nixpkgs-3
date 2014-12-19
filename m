From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added package attribute to ejabberd.nix module
Date: Fri, 19 Dec 2014 09:36:06 +0000
Message-ID: <5351.c67616688@nixpkgs.nixlore.dev>
In-Reply-To: <5351@nixpkgs.nixlore.dev>
References: <5351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5351#issuecomment-67616688
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the mailing list:
"Add a "package" option in ejabberd.nix to specify which package to use
for the ejabberd service. So that you can do services.ejabberd.package =
chaaz-ejabberd;
This is an acceptable change in nixpkgs itself if you issue a PR."
