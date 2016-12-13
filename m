From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pillow fails to build on Darwin
Date: Tue, 13 Dec 2016 16:30:08 +0000
Message-ID: <21121.c266787124@nixpkgs.nixlore.dev>
In-Reply-To: <21121@nixpkgs.nixlore.dev>
References: <21121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21121#issuecomment-266787124
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the tests are trying to call `screencapture`, might be missing from the buildInputs.
