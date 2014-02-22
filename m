From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgee: Update to 0.13.90 and enable checks
Date: Sat, 22 Feb 2014 09:44:43 +0000
Message-ID: <1770.c35798907@nixpkgs.nixlore.dev>
In-Reply-To: <1770@nixpkgs.nixlore.dev>
References: <1770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1770#issuecomment-35798907
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That test is random, you can reproduce with gtester ./tests --seed=R02Sa164ea1439c0ef8fda24822549dc55bf
Upstream fixed exactly this bug for this release, that's why I updated libgee, but apparently the fix wasn't enough :-(. Reported upstream: https://bugzilla.gnome.org/show_bug.cgi?id=724944
