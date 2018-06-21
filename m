From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quassel fails to build with Qt 5.11
Date: Thu, 21 Jun 2018 22:17:46 +0000
Message-ID: <42352.c399260927@nixpkgs.nixlore.dev>
In-Reply-To: <42352@nixpkgs.nixlore.dev>
References: <42352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42352#issuecomment-399260927
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlikely that #42351 gets merged fast, but an upgrade to 5.11.1 would also fix this issue, because qt5_use_modules was reintroduced.
