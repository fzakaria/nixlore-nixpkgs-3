From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcunit: 3.0 -> 3.0.2
Date: Fri, 09 Feb 2018 18:38:50 +0000
Message-ID: <34669.c364520196@nixpkgs.nixlore.dev>
In-Reply-To: <34669@nixpkgs.nixlore.dev>
References: <34669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34669#issuecomment-364520196
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit broke the build of `bctoolbox`, which in turn is a dependency of `linphone`, a rather nice VoIP software I frequently use.

@GrahamcOfBorg build linphone
