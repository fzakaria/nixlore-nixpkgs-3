From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.19.2 -> 2.20.0
Date: Mon, 10 Dec 2018 00:25:29 +0000
Message-ID: <51806.c445594513@nixpkgs.nixlore.dev>
In-Reply-To: <51806@nixpkgs.nixlore.dev>
References: <51806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51806#issuecomment-445594513
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 2 test failures in addition to the newly skipped t9902-completion.sh:
1. t0205-gettext-poison.sh
2. t5801-remote-helpers.sh
