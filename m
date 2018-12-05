From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.5.3 -> 1.6.0
Date: Wed, 05 Dec 2018 10:09:20 +0000
Message-ID: <51386.c444430888@nixpkgs.nixlore.dev>
In-Reply-To: <51386@nixpkgs.nixlore.dev>
References: <51386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51386#issuecomment-444430888
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's see aarch64 does not run into trouble with thread limits on the second try:
@GrahamcOfBorg build gitea
