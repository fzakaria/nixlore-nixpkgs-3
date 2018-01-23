From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using inline-r error "dyld: Library not loaded: libR.dylib"
Date: Tue, 23 Jan 2018 22:42:44 +0000
Message-ID: <34202.c359956792@nixpkgs.nixlore.dev>
In-Reply-To: <34202@nixpkgs.nixlore.dev>
References: <34202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34202#issuecomment-359956792
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the install_name is probably not set correctly.
