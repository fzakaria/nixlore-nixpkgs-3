From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing a lot of translation in plasma5-based system.
Date: Wed, 10 Jul 2019 15:12:17 +0000
Message-ID: <37741.c510104000@nixpkgs.nixlore.dev>
In-Reply-To: <37741@nixpkgs.nixlore.dev>
References: <37741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37741#issuecomment-510104000
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe those packages should "out" by default instead?

If including the localizations in `.bin` would create a cyclic dependency, then there is no reason to have distinct `.bin` and `.out` outputs in the first place. So: yes.
