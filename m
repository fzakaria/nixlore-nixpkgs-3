From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9copy: init at 3.0.3
Date: Sat, 20 Jun 2015 22:23:04 +0000
Message-ID: <8435.c113830452@nixpkgs.nixlore.dev>
In-Reply-To: <8435@nixpkgs.nixlore.dev>
References: <8435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8435#issuecomment-113830452
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes I have the same problem. I don't know if a application also works on other platforms (like Darwin). Maybe we should introduce a new tag? Something like `needs-testing` in combination with `darwin` (or a different platform)
