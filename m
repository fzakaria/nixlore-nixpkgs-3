From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcurl: Honor $SSL_CERT_FILE
Date: Wed, 19 Nov 2014 23:25:01 +0000
Message-ID: <5047.c63734131@nixpkgs.nixlore.dev>
In-Reply-To: <5047@nixpkgs.nixlore.dev>
References: <5047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5047#issuecomment-63734131
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra any opposition to merging this? Should it go in staging?

I'd love to see all packages that want to use `ca-cert` patched to use SSL_CERT_FILE. Less environment variables to maintain.
