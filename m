From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asciidoc-full depends on Java
Date: Thu, 15 Mar 2018 09:45:15 +0000
Message-ID: <37045.c373318011@nixpkgs.nixlore.dev>
In-Reply-To: <37045@nixpkgs.nixlore.dev>
References: <37045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37045#issuecomment-373318011
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, so this problem is due to _licensing_, not wanting to use non-free software? I didn't pick up on that earlier.

How about adding a disableJava option, that has priority over enableStandardFeatures? Hm, this feels like a local solution to a global problem.
