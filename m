From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages: add a bunch
Date: Tue, 08 Nov 2016 12:14:37 +0000
Message-ID: <20219.c259121527@nixpkgs.nixlore.dev>
In-Reply-To: <20219@nixpkgs.nixlore.dev>
References: <20219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20219#issuecomment-259121527
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oxij if no tests are provided the tests shoudl be disabled. Furthermore, when tests are disabled, include a comment explaining why.

Done.

I suggest enforcing this property in the package builder somewhere: "code is law".
