From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fusermount suid wrapper not in PATH in builds
Date: Wed, 14 Jan 2015 06:41:34 +0000
Message-ID: <5654.c69875570@nixpkgs.nixlore.dev>
In-Reply-To: <5654@nixpkgs.nixlore.dev>
References: <5654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5654#issuecomment-69875570
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we don't allow for installing suid programs in the nix store. I just pulled #5720 - is this good to close?
