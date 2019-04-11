From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build for toolchains for CloudABI / WASI
Date: Thu, 11 Apr 2019 11:31:57 +0000
Message-ID: <59285.c482077636@nixpkgs.nixlore.dev>
In-Reply-To: <59285@nixpkgs.nixlore.dev>
References: <59285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59285#issuecomment-482077636
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussing whether to add support for another platform (especially a non-POSIX platform) is best done via an RFC. A quick look at the number of patches at https://github.com/NuxiNL/cloudabi-ports/tree/master/packages suggests that the overhead in supporting this platform would be considerable.
