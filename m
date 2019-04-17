From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ejabberd: refactor module, add test
Date: Wed, 17 Apr 2019 21:12:41 +0000
Message-ID: <59731.c484263539@nixpkgs.nixlore.dev>
In-Reply-To: <59731@nixpkgs.nixlore.dev>
References: <59731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59731#issuecomment-484263539
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `/var/lock/ejabberdctl` is not needed for anything anymore, so I dropped that and converted the other two directories to `tmpfiles`.
