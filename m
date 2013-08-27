From: "Rotsor" <Rotsor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: skype-call-recorder fails to link mentioning libpng and zlib
Date: Tue, 27 Aug 2013 02:59:06 +0000
Message-ID: <867.c23310178@nixpkgs.nixlore.dev>
In-Reply-To: <867@nixpkgs.nixlore.dev>
References: <867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/867#issuecomment-23310178
X-GitHub-Login: Rotsor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I convert an issue into a pull request?

I fixed the problem here:

https://github.com/Rotsor/nixpkgs/tree/skype-recorder

This makes id3lib aware of zlib already existing so it avoids building its own version.
