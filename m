From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre doesn't build with PaX
Date: Mon, 10 Apr 2017 21:48:34 +0000
Message-ID: <19468.c293089080@nixpkgs.nixlore.dev>
In-Reply-To: <19468@nixpkgs.nixlore.dev>
References: <19468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19468#issuecomment-293089080
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Apr 10, 2017 at 01:46:28PM -0700, Joachim F. wrote:
> @jeaye you can patch the build to apply paxmark to the offending binary or just disable per-executable PaX outright if it's a problem for you.

Right. Wouldn't every NixOS user with grsecurity = true and PCRE installed have this issue?
