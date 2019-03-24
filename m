From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] tree-wide: nixos: /var/run -> /run
Date: Sun, 24 Mar 2019 20:17:29 +0000
Message-ID: <51918.c475995730@nixpkgs.nixlore.dev>
In-Reply-To: <51918@nixpkgs.nixlore.dev>
References: <51918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51918#issuecomment-475995730
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Thanks a lot of the feedback! I've applied the changes (with your script, thanks!) and split the package-related commits off to a separate PR: #58222. That PR is based on latest `staging`.

I split the wpa_supplicant and the asterisk commits in 2 (a nixos and a pkgs commit). The pkgs commit of those were also moved to #58222. It _should_ still be compatible if `/var/run` is indeed linked to `/run`
