From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyrus_sasl: Fix CVE-2013-4122
Date: Mon, 30 Oct 2017 16:02:29 +0000
Message-ID: <30964.c340492748@nixpkgs.nixlore.dev>
In-Reply-To: <30964@nixpkgs.nixlore.dev>
References: <30964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30964#issuecomment-340492748
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't look like a mass rebuild to me.

Edit: Okay, this rebuilds go at least but not packages like systemd or chromium. Better push this to staging with the other mass rebuilds.
