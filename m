From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Sun, 09 Oct 2016 09:32:23 +0000
Message-ID: <18868.rc82518637@nixpkgs.nixlore.dev>
In-Reply-To: <18868.rc82516806@nixpkgs.nixlore.dev>
References: <18868@nixpkgs.nixlore.dev> <18868.rc82516806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18868#discussion_r82518637
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enpass/update_script.py b/pkgs/tools/security/enpass/update_script.py
> @@ -0,0 +1,95 @@
> +from __future__ import print_function

well, it has to load stuff from a debian repo - there is no easy install able tarball source
