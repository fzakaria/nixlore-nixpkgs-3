From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Update openssh to 7.8p1, disable DSA host keys in client-side config
Date: Tue, 25 Sep 2018 09:06:29 +0000
Message-ID: <47312.c424263809@nixpkgs.nixlore.dev>
In-Reply-To: <47312@nixpkgs.nixlore.dev>
References: <47312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47312#issuecomment-424263809
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partial replacement of #36937 (cc @yegortimoshenko as author).
cc @edolstra as I know you are interested in a smooth upgrade path re: DSA (see https://github.com/NixOS/nixpkgs/pull/36937#issuecomment-373678883) for example.
As this is a client side change, I don't think this would cause an unrecoverable lockout.
Still WIP but would like to get your feedback on the approach.
