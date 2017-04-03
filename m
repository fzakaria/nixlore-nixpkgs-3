From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pharo broken on 17.03
Date: Mon, 03 Apr 2017 14:05:41 +0000
Message-ID: <24541.c291153550@nixpkgs.nixlore.dev>
In-Reply-To: <24541@nixpkgs.nixlore.dev>
References: <24541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24541#issuecomment-291153550
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. The problem is `pic` hardening and I have pushed a fix at #24595.
