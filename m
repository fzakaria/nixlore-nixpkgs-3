From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Sun, 09 Oct 2016 07:30:40 +0000
Message-ID: <18868.rc82516806@nixpkgs.nixlore.dev>
In-Reply-To: <18868.patch.98895f5b6765@nixpkgs.nixlore.dev>
References: <18868@nixpkgs.nixlore.dev> <18868.patch.98895f5b6765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18868#discussion_r82516806
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enpass/update_script.py b/pkgs/tools/security/enpass/update_script.py
> @@ -0,0 +1,95 @@
> +from __future__ import print_function

Looks a little bit complicated for a simple version update script, but if it floats the boat...
