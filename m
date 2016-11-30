From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clisp doesn't build on Darwin
Date: Wed, 30 Nov 2016 08:21:25 +0000
Message-ID: <20062.c263811249@nixpkgs.nixlore.dev>
In-Reply-To: <20062@nixpkgs.nixlore.dev>
References: <20062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20062#issuecomment-263811249
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the change referenced above, CLisp refused to build because some of the dependencies and configuration options were Linux-only. After that, it did.

I'll take a look at this, but it won't be until Saturday.
