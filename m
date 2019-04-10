From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: make machine configuration configurable
Date: Wed, 10 Apr 2019 14:46:01 +0000
Message-ID: <59225.c481721510@nixpkgs.nixlore.dev>
In-Reply-To: <59225@nixpkgs.nixlore.dev>
References: <59225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59225#issuecomment-481721510
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer perhaps we could make a single list go in the file, rather than a bunch of `>>` statements. That would solve @volth's need for arbitrary `extraFlags`.
