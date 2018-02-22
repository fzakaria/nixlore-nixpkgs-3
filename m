From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: connman: fails to build
Date: Thu, 22 Feb 2018 12:46:55 +0000
Message-ID: <35332.c367669857@nixpkgs.nixlore.dev>
In-Reply-To: <35332@nixpkgs.nixlore.dev>
References: <35332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35332#issuecomment-367669857
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be a known issue, addressed in https://git.kernel.org/pub/scm/network/connman/connman.git/commit/?id=bdfb3526466f8fb8f13d9259037d8f42c782ce24.  I will see if that resolves the issue, and if so, I'll put together a PR.
