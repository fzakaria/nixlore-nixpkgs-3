From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcurl: Honor $SSL_CERT_FILE
Date: Wed, 19 Nov 2014 22:51:33 +0000
Message-ID: <5047.c63729709@nixpkgs.nixlore.dev>
In-Reply-To: <5047@nixpkgs.nixlore.dev>
References: <5047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5047#issuecomment-63729709
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushed an update which will use either `CURL_CA_BUNDLE` or `SSL_CERT_FILE`.
