From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audit.log rotation
Date: Tue, 11 Jun 2024 17:13:34 +0000
Message-ID: <44059.c2161250194@nixpkgs.nixlore.dev>
In-Reply-To: <44059@nixpkgs.nixlore.dev>
References: <44059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44059#issuecomment-2161250194
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> without any log rotation

as far as i understand the log _will_ be rotated at something like 6mb (according to upstream docs and RHEL sources i searched)

that being said, though, this module could benefit from a `settings` option which allows the user to more easily configure the software

---

@ljxfstorm do you use this nixos module? _and_ are you interested in enhancing it?
