From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: 3.8.3 -> 3.9.0
Date: Wed, 19 Dec 2018 10:00:49 +0000
Message-ID: <51487.c448537824@nixpkgs.nixlore.dev>
In-Reply-To: <51487@nixpkgs.nixlore.dev>
References: <51487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51487#issuecomment-448537824
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b according to ddclient [changelog](https://github.com/ddclient/ddclient/blob/02c983a991531f5bb1637701b9d0c399094bba29/ChangeLog#L10), they've switched from JSON::Any to JSON:PP in the new release. This explains why it works without having JSONAny package in buildInputs.
