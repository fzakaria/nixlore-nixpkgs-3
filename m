From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious "bash: hash: hashing disabled" when activating virtualenv
Date: Sun, 12 Jan 2020 16:39:02 +0000
Message-ID: <69396.c573433250@nixpkgs.nixlore.dev>
In-Reply-To: <69396@nixpkgs.nixlore.dev>
References: <69396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69396#issuecomment-573433250
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think silencing the output is the right way to go. We are just dealing with symptoms.

I don't really understand what is going on though. If `set -h` makes sense then it is probably better.
