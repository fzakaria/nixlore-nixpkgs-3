From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokerth: 1.1.1 -> 1.1.2, refactor, Qt 5
Date: Tue, 16 Oct 2018 14:31:03 +0000
Message-ID: <46920.r165192175@nixpkgs.nixlore.dev>
In-Reply-To: <46920@nixpkgs.nixlore.dev>
References: <46920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46920#pullrequestreview-165192175
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works :-) However, `pokerth` derivation now builds both client and server which results in longer build time. It should be just `pokerth.client` instead.
