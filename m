From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python keyring library fails to build on Darwin
Date: Thu, 27 Jul 2017 21:53:51 +0000
Message-ID: <27681.c318497268@nixpkgs.nixlore.dev>
In-Reply-To: <27681@nixpkgs.nixlore.dev>
References: <27681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27681#issuecomment-318497268
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding an item to keychain doesn't really sound like a test that we should be running during a build.
