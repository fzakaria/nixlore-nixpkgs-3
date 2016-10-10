From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huginn: init at 2016-09-14
Date: Mon, 10 Oct 2016 22:25:54 +0000
Message-ID: <18590.rc82694537@nixpkgs.nixlore.dev>
In-Reply-To: <18590.rc82694150@nixpkgs.nixlore.dev>
References: <18590@nixpkgs.nixlore.dev> <18590.rc82694150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18590#discussion_r82694537
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/huginn/Gemfile b/pkgs/applications/misc/huginn/Gemfile
> @@ -0,0 +1,169 @@
> +Encoding.default_external = Encoding::UTF_8

ok, this will not work, because you apply patches.
