From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build Go binaries with CGO disabled
Date: Wed, 13 Dec 2017 17:57:08 +0000
Message-ID: <32617.c351471077@nixpkgs.nixlore.dev>
In-Reply-To: <32617@nixpkgs.nixlore.dev>
References: <32617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32617#issuecomment-351471077
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not reproduce this. `CGO_ENABLED = 0;` and my `preBuild` are enough to statically build an application using `golang.org/x/text/unicode/norm`. (EDIT: and `os/user` to trigger the dynamic executable by default.)
