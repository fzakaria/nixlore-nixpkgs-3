From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove perl dependency in activation scripts
Date: Sat, 20 Feb 2021 23:31:36 +0000
Message-ID: <51198.c782765341@nixpkgs.nixlore.dev>
In-Reply-To: <51198@nixpkgs.nixlore.dev>
References: <51198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51198#issuecomment-782765341
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all for Rust in general, but I'm not sure we want activation scripts in a compiled language.

Activation scripts are one of the few "moving parts" of a NixOS system, and I imagine there are a lot of situations where the ability to easily read, debug, and edit them would help with recovering from weird bugs. I've never personally ended up in such a situation, so it'd be interesting to hear from anyone who has.
