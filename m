From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcurl: Honor $SSL_CERT_FILE
Date: Tue, 25 Nov 2014 21:13:10 +0000
Message-ID: <5047.c64471784@nixpkgs.nixlore.dev>
In-Reply-To: <5047@nixpkgs.nixlore.dev>
References: <5047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5047#issuecomment-64471784
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra @lethalman opinions please?

When merging this we'd be choosing the stance that any nixpkgs package that uses system-wide SSL certificates should be patched to also listen to SSL_CERT_FILE, to ensure controllable state.
