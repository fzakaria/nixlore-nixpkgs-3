From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seanime.denshi: init at 3.10.5
Date: Thu, 16 Jul 2026 10:58:34 +0000
Message-ID: <494341.c4991049141@nixpkgs.nixlore.dev>
In-Reply-To: <494341@nixpkgs.nixlore.dev>
References: <494341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494341#issuecomment-4991049141
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260716105834.Nzd4M6KsMfYNXpg7QtvJf9Xxg1ml6gA1yR0Zbje3uag@z>

Updated package to 3.10.0.
This update changed the build process a little and moved the patched part elsewhere.

ı also changed the manual `native-builds` copying to be more consistent with upstream, this also meant I needed to use `chdir` as well.
