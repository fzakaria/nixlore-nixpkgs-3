From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: switch to libsecret and use it by default
Date: Sat, 01 Dec 2018 22:14:33 +0000
Message-ID: <51044.c443462711@nixpkgs.nixlore.dev>
In-Reply-To: <51044@nixpkgs.nixlore.dev>
References: <51044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51044#issuecomment-443462711
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I havn't tried to test it yet, but here are a few observations about nextcloud-client version 2.5.0.  It seems to be quite different from version 2.3.3 and incompatible with it: upgrading-downgrading-upgrading seems to cause losing connection configuration.  There are a [number of issue](https://github.com/nextcloud/desktop/issues?utf8=%E2%9C%93&q=is%3Aissue+is%3Aopen+2.5) reported about version 2.5.0, and on Ubuntu i experienced [file disappearance](https://github.com/nextcloud/desktop/issues/899) with it.
