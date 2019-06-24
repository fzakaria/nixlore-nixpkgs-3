From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yj: init at 4.0.0
Date: Mon, 24 Jun 2019 10:54:26 +0000
Message-ID: <63621.c504960492@nixpkgs.nixlore.dev>
In-Reply-To: <63621@nixpkgs.nixlore.dev>
References: <63621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63621#issuecomment-504960492
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder what it does if you have a heterogenous list in JSON and try to convert to TOML.

It only uses the golang default libraries, so you’ll have to defer to them. Probably something absurdly questionable.

---

@marsam ping
