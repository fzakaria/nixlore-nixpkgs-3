From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver: add mypy support
Date: Mon, 11 Nov 2019 10:47:42 +0000
Message-ID: <73033.r314821395@nixpkgs.nixlore.dev>
In-Reply-To: <73033@nixpkgs.nixlore.dev>
References: <73033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73033#pullrequestreview-314821395
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I'm getting a Syntax Error in test-driver.py with your changes: SyntaxError: annotated name 'log' can't be global. (line 786)
Edit: It seems to be caused by the forward references. After commenting it out I don't get the syntax error anymore.
