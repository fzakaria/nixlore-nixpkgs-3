From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: avoid hard-coded requests version (use the nix package version)
Date: Thu, 22 Aug 2019 23:31:14 +0000
Message-ID: <67286.c524116289@nixpkgs.nixlore.dev>
In-Reply-To: <67286@nixpkgs.nixlore.dev>
References: <67286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67286#issuecomment-524116289
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR to fix this upstream, I don't blame them for being adverse to having more flexible versioning, but it would make life easier.

https://github.com/awslabs/aws-sam-cli/pull/1363
