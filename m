From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dat: init at 13.13.1
Date: Thu, 23 Jan 2020 12:19:28 +0000
Message-ID: <78356.c577657700@nixpkgs.nixlore.dev>
In-Reply-To: <78356@nixpkgs.nixlore.dev>
References: <78356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78356#issuecomment-577657700
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `preFixup` phase is taken from the `now-cli` package. It might be worth refactoring into a common function used by both packages, but I don't know how exactly to do this. Suggestions welcome!
