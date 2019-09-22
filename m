From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sun, 22 Sep 2019 15:29:57 +0000
Message-ID: <69175.c533891598@nixpkgs.nixlore.dev>
In-Reply-To: <69175@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#issuecomment-533891598
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, some new problems.
This is relatively new territory for me.
```
building Nix...
building the system configuration...
error: evaluation aborted with the following error message: 'generators.mkValueStringDefault: attrsets not supported: { "_type" = "if"; "condition" = false; "content" = "/var/lib/lokinet/log"; }'
(use '--show-trace' to show detailed location information)
```
