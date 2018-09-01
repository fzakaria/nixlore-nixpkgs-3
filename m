From: "bschommer" <bschommer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.menhir: 20170712 -> 20180530
Date: Sat, 01 Sep 2018 12:50:16 +0000
Message-ID: <45566.c417857616@nixpkgs.nixlore.dev>
In-Reply-To: <45566@nixpkgs.nixlore.dev>
References: <45566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45566#issuecomment-417857616
X-GitHub-Login: bschommer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the moment the current version of menhir is stable enough to build CompCert. There will be probably some changes in the near future when the issue described in https://github.com/AbsInt/CompCert/pull/231 is fixed in the upstream version of menhir, but that could still take some time. Concerning verasco @jhjourdan probably knows more of its status.
