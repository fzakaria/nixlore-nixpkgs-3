From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] accountsservice: refactor package and service
Date: Mon, 13 Jun 2016 15:34:12 +0000
Message-ID: <15893.c225618042@nixpkgs.nixlore.dev>
In-Reply-To: <15893@nixpkgs.nixlore.dev>
References: <15893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15893#issuecomment-225618042
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda if accountsservice is started with something like `NIXOS_USERS_PURE=1` then it will throw the exceptions, otherwise not. That is, at runtime, instead of compile time.
