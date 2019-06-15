From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picolisp: fix help functionality
Date: Sat, 15 Jun 2019 19:34:13 +0000
Message-ID: <63139.c502393650@nixpkgs.nixlore.dev>
In-Reply-To: <63139@nixpkgs.nixlore.dev>
References: <63139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63139#issuecomment-502393650
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if it is in the wrapper, it is not needed in `buildInputs` (the other way round to what you tried)
