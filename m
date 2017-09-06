From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Wed, 06 Sep 2017 17:12:33 +0000
Message-ID: <24844.c327551707@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-327551707
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat relatedly, I patched cctools in https://github.com/tpoechtrager/cctools-port/pull/34 as a step towards better solving the sierra linking problems. If we likewise patch binutils, then ld-wrapper can leverage ld to resolve libraries rather than fake it on its own. 

CC @orivej
