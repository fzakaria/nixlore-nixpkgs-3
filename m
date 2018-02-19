From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: substituteInPlace: no warning when "--replace" doesn't match
Date: Mon, 19 Feb 2018 14:37:53 +0000
Message-ID: <21195.c366711359@nixpkgs.nixlore.dev>
In-Reply-To: <21195@nixpkgs.nixlore.dev>
References: <21195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21195#issuecomment-366711359
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d really love to see this tackled. It just feels wrong to have it silently skip explicit replacement lines and we’ll probably notice lots of buggy replacements once we default to failing.
