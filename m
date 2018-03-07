From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: init at 0.4.14
Date: Wed, 07 Mar 2018 15:46:12 +0000
Message-ID: <35609.r101979746@nixpkgs.nixlore.dev>
In-Reply-To: <35609@nixpkgs.nixlore.dev>
References: <35609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35609#pullrequestreview-101979746
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That doesn't take care of Lutris components installable via the interface (IIRC that includes Wine, various emulators). The proper solution is `buildFHSUserEnv`.
