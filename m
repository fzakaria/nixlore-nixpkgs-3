From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage does not work with private/ssh dependencies
Date: Mon, 20 Jun 2022 22:26:11 +0000
Message-ID: <37010.c1160899222@nixpkgs.nixlore.dev>
In-Reply-To: <37010@nixpkgs.nixlore.dev>
References: <37010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37010#issuecomment-1160899222
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still not possible to fetch packages defined using `git+ssh` using `buildRustPackage`, and there's no workaround documented in the handbook.

/cc @Ericson2314 @Artturin In the off chance you have some workaround ideas.
