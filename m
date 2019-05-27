From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] acts: init at 1.3
Date: Mon, 27 May 2019 17:41:58 +0000
Message-ID: <54381.c496273491@nixpkgs.nixlore.dev>
In-Reply-To: <54381@nixpkgs.nixlore.dev>
References: <54381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54381#issuecomment-496273491
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus conflicts fixed.

I'm still unsure if this warrants a NixOS module, with config file generation, or if it the package is enough for now, and we can expect users to add a file to `/etc/acts.conf` manually.
