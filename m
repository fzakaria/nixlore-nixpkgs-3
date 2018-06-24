From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus no longer works in firefox or chromium with gnome 3.28
Date: Sun, 24 Jun 2018 20:21:22 +0000
Message-ID: <37853.c399784739@nixpkgs.nixlore.dev>
In-Reply-To: <37853@nixpkgs.nixlore.dev>
References: <37853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37853#issuecomment-399784739
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@laMudri yes, this looks like a dupicate of #11558 (mismatch between versions of glib used by ibus from system profile and gtk programs in user profile).

@tycho01 No, we do have 3.28 (https://github.com/NixOS/nixpkgs/pull/36893), we just keep forgetting to update the attribute because it is almost never used.
