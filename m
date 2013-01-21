From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update to gcc 4.7
Date: Mon, 21 Jan 2013 11:13:00 +0000
Message-ID: <237.c12493405@nixpkgs.nixlore.dev>
In-Reply-To: <237@nixpkgs.nixlore.dev>
References: <237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237#issuecomment-12493405
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Jan 21, 2013 at 03:08:45AM -0800, Rob Vermaas wrote:

> You request it at either me or niksnut, telling us what is the branch name, purpose of the branch, and the release.nix expression that should be used (which has the smaller subset in it).

Ah ok, well I think I already considered it 'requested'. :) Nevertheless, I
don't think it will be very useful, if it's without the full packages. Niksnut
concerns were about having some packages not building, and we should detect
them.

A small subset would tell that gcc47 doesn't fail directly; but I think it
should work quite enough already.

In short, I don't think a small subset would be useful, in terms of making
niksnut accept gcc 4.7.
