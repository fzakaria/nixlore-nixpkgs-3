From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-open in plasma5 fails when multiple desktop files for the same firefox exist and some are invalid
Date: Sat, 25 Mar 2017 15:58:14 +0000
Message-ID: <24316.c289220680@nixpkgs.nixlore.dev>
In-Reply-To: <24316@nixpkgs.nixlore.dev>
References: <24316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24316#issuecomment-289220680
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the implementation of "default" browsers is buggy (see #4370).
Your specific case should be solved with https://github.com/NixOS/nixpkgs/pull/23516.
