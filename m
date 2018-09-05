From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pyopenssl: Disable some tests, for libressl support.
Date: Wed, 05 Sep 2018 11:44:52 +0000
Message-ID: <46072.c418700858@nixpkgs.nixlore.dev>
In-Reply-To: <46072@nixpkgs.nixlore.dev>
References: <46072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46072#issuecomment-418700858
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't unconditionally disable any tests that work with openssl.
