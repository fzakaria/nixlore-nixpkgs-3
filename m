From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install clojure and leiningen into the same environment
Date: Wed, 29 Oct 2014 21:57:45 +0000
Message-ID: <4720.c61012376@nixpkgs.nixlore.dev>
In-Reply-To: <4720@nixpkgs.nixlore.dev>
References: <4720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4720#issuecomment-61012376
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well from a user POV I can see why it's weird - `leiningen` is a build tool, not a compiler. That's like saying you can install `make` or `gcc`, but not both.
