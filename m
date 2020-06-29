From: "QuentinI" <QuentinI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] summon: init at 0.8.2
Date: Mon, 29 Jun 2020 14:58:23 +0000
Message-ID: <87969.c651176413@nixpkgs.nixlore.dev>
In-Reply-To: <87969@nixpkgs.nixlore.dev>
References: <87969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87969#issuecomment-651176413
X-GitHub-Login: QuentinI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp sorry for the long silence, quarantine disrupted my plans quite a bit. I rebased the commits as you asked and provided an optional patch which tries to resolve non-qualified provider names, i.e. `summon -p gopass` works now.
