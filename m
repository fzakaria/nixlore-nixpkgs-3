From: "0mbi" <0mbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parinfer-rust: init at 0.3.1
Date: Tue, 07 May 2019 19:12:09 +0000
Message-ID: <61093.c490218077@nixpkgs.nixlore.dev>
In-Reply-To: <61093@nixpkgs.nixlore.dev>
References: <61093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61093#issuecomment-490218077
X-GitHub-Login: 0mbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with nix-review:
```shell
echo "(eval '(+ 1 2 3)" | parinfer-rust
(eval '(+ 1 2 3))
```
