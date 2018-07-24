From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bazel: test a real-world workspace that uses rules_go and rules_nodejs
Date: Tue, 24 Jul 2018 19:44:53 +0000
Message-ID: <43507.c407528568@nixpkgs.nixlore.dev>
In-Reply-To: <43507@nixpkgs.nixlore.dev>
References: <43507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43507#issuecomment-407528568
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For consumers of rules_go, the trick is to tell it to use the "host sdk" in the WORKSPACE file configuration.
