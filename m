From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcurl: Honor $SSL_CERT_FILE
Date: Wed, 19 Nov 2014 14:08:49 +0000
Message-ID: <5047.c63644349@nixpkgs.nixlore.dev>
In-Reply-To: <5047@nixpkgs.nixlore.dev>
References: <5047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5047#issuecomment-63644349
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't this break `CURL_CA_BUNDLE`?
