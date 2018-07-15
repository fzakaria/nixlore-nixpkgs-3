From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cura "stable" should be called legacy, and Cura needs updating
Date: Sun, 15 Jul 2018 06:51:15 +0000
Message-ID: <43499.c405071424@nixpkgs.nixlore.dev>
In-Reply-To: <43499@nixpkgs.nixlore.dev>
References: <43499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43499#issuecomment-405071424
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just using a different package name wouldn't help as the binary and related files would need to be renamed as well if you are planning to install them side by side. They already have different attribute names such that there shouldn't be any mix-ups. However, `cura-legacy` would indeed be a better name.

The update for Cura 3.4.1 is on its way, see  #43541.
