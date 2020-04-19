From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introducing services.acme.email encourages setups which potentially leak security information
Date: Sun, 19 Apr 2020 20:25:38 +0000
Message-ID: <85534.c616219568@nixpkgs.nixlore.dev>
In-Reply-To: <85534@nixpkgs.nixlore.dev>
References: <85534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85534#issuecomment-616219568
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose checking back with LE (via their forum) about how this mail address is being used, if you're concerned about account compromise.

> If NixOS's ACME integration required the email from the beginning, it would be just the same issue (or non-issue) like everyone face. However, introducing this requirement when upgrading an already working system is a bit different, like I described before.

When switching to a new release, NixOS users are expected to read and act on the release notes, as well as on evaluation failures due to changed module options.

We do change options via a new release, and the fact that the email address is now required is clearly visible.

I don't really see anything actionable in nixpkgs at this time, closing.
