From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rust-analyzer: init at unstable-2020-03-09
Date: Wed, 08 Apr 2020 12:48:48 +0000
Message-ID: <77752.c610939208@nixpkgs.nixlore.dev>
In-Reply-To: <77752@nixpkgs.nixlore.dev>
References: <77752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77752#issuecomment-610939208
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Granted I'm not overly familiar with vsix instrumentation in nix, but perhaps in this scenario it would be better to have the extension as an output of the main package then? I do see your point, however. My other solution would be to break the dependency between the packages. The duplication isn't too much of an issue since the source would be reused (identical hash) anyway.
