From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: add imagick + mailparse support
Date: Tue, 26 Jun 2018 05:56:03 +0000
Message-ID: <42363.c400187825@nixpkgs.nixlore.dev>
In-Reply-To: <42363@nixpkgs.nixlore.dev>
References: <42363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42363#issuecomment-400187825
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this is needed?

The configure script outputs the following:

```
configure: WARNING: unrecognized options: --enable-imagick, --enable-mailparse, --with-mcrypt
```
