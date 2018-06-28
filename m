From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox, firefox-bin: 60.0.2 -> 61.0, firefox-esr: 52.8.1esr -> 52.9.0esr, 60.0.2esr -> 60.1.0esr, nss: 3.36.4 -> 3.38 [Critical security fixes]
Date: Thu, 28 Jun 2018 18:21:46 +0000
Message-ID: <42729.c401127962@nixpkgs.nixlore.dev>
In-Reply-To: <42729@nixpkgs.nixlore.dev>
References: <42729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42729#issuecomment-401127962
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes look good so far. For version >=61 you might want to remove system hunspell support (https://bugzilla.mozilla.org/show_bug.cgi?id=1460600).
