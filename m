From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyp: init at 1.0.0
Date: Sun, 05 Jun 2022 05:00:22 +0000
Message-ID: <87605.r995975646@nixpkgs.nixlore.dev>
In-Reply-To: <87605@nixpkgs.nixlore.dev>
References: <87605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87605#pullrequestreview-995975646
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cool tool, tested with:

```sh
nix-build -A pyp
ls | ./result/bin/pyp 'x[:3]'
```

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
