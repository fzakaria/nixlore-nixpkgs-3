From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Symlink several lib/*/include paths to dev outputs
Date: Thu, 14 Apr 2016 01:02:24 +0000
Message-ID: <14676.c209706173@nixpkgs.nixlore.dev>
In-Reply-To: <14676@nixpkgs.nixlore.dev>
References: <14676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14676#issuecomment-209706173
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...shame on me, CMake has `GTK2_GLIBCONFIG_INCLUDE_DIR` which we already set everywhere. No reason to patch this.
