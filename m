From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 00:09:54 +0000
Message-ID: <48637.rc226133848@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226133848
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/elementary-default-settings/wingpanel-overrides.patch b/pkgs/desktops/elementary/elementary-default-settings/wingpanel-overrides.patch
> @@ -0,0 +1,12 @@
> +diff --git a/wingpanel.d/io.elementary.greeter.whitelist b/wingpanel.d/io.elementary.greeter.whitelist

 Unless this is expected to become a file in the future, we can just add it to the repo instead of patch an copy it with something like `cp ${./io.elementary.greeter.whitelist} $out/etc/wingpanel.d`.
