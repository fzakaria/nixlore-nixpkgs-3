From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.7.16 -> 3.7.17
Date: Tue, 06 Aug 2019 19:19:40 +0000
Message-ID: <66151.c518807196@nixpkgs.nixlore.dev>
In-Reply-To: <66151@nixpkgs.nixlore.dev>
References: <66151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66151#issuecomment-518807196
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin.

```
  You are natively building Erlang/OTP for a later version of MacOSX
  than current version (10.10). You either need to
  cross-build Erlang/OTP, or set the environment variable
  MACOSX_DEPLOYMENT_TARGET to 10.10 (or a lower version).
```
