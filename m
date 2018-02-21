From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fix bool handling for empty and zero values
Date: Wed, 21 Feb 2018 16:24:24 +0000
Message-ID: <35266.r98261304@nixpkgs.nixlore.dev>
In-Reply-To: <35266@nixpkgs.nixlore.dev>
References: <35266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35266#pullrequestreview-98261304
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great catch! I had verified `a=''; let a |= <something>` works, but not when the RHS is empty. Just got these two code golf / style things.
