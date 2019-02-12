From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mlt: 6.10.0 -> 6.12.0
Date: Tue, 12 Feb 2019 16:06:31 +0000
Message-ID: <51370.c462820134@nixpkgs.nixlore.dev>
In-Reply-To: <51370@nixpkgs.nixlore.dev>
References: <51370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51370#issuecomment-462820134
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged the two mlt expressions, which seems high-level good (as well as a few dependencies that seem no heavier than what's already pulled in) but should make sure shotcut and kdenlive both still work.  I nuked the "fix motiv.dev" postInstall as likely kruft but will revisit.
