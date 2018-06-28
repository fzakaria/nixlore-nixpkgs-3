From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phantomjs seems to be broken on macOS
Date: Thu, 28 Jun 2018 07:13:21 +0000
Message-ID: <31188.c400935768@nixpkgs.nixlore.dev>
In-Reply-To: <31188@nixpkgs.nixlore.dev>
References: <31188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31188#issuecomment-400935768
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The phantomjs in nixpkgs refers to phantomjs-1.9.8, and is fetched as a binary from upstream. This binary is no longer compatible with current macOS, and there's an [upstream bug report][] indicating it broke in 10.12. Since 1.9.8 is no longer supported, this won't be fixed upstream.

[upstream bug report]: https://github.com/ariya/phantomjs/issues/14558
