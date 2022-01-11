From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Tue, 11 Jan 2022 17:59:10 +0000
Message-ID: <55276.c1010220036@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-1010220036
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on https://github.com/NixOS/nixpkgs/pull/154320 I found out that Fedora deprecated nscd because of [slow maintenance and existing serious issues](https://fedoraproject.org/wiki/Changes/DeprecateNSCD#Benefit_to_Fedora). These issues sound serious enough for us to also consider it a problem.
