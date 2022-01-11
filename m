From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git commands fail on OS X due to Apple's custom SSH config options
Date: Tue, 11 Jan 2022 13:29:05 +0000
Message-ID: <15686.c1009965324@nixpkgs.nixlore.dev>
In-Reply-To: <15686@nixpkgs.nixlore.dev>
References: <15686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15686#issuecomment-1009965324
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uri-canva, currently OpenSSH is not built as part of the Apple open source releases. I'm also not sure that would be desirable given how long the SDK/open source releases can lag on the latest release of macOS and I suppose this would apply to OpenSSH as well, AFAIK Apple doesn't update the open source releases for previous versions of macOS much?
