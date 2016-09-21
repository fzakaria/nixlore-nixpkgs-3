From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Wed, 21 Sep 2016 11:43:01 +0000
Message-ID: <18792.rc79814030@nixpkgs.nixlore.dev>
In-Reply-To: <18792@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#discussion_r79814030
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/0001-add-post-extract-hook.patch b/pkgs/development/interpreters/ruby/0001-add-post-extract-hook.patch
> @@ -19,3 +28,6 @@ index a88d393..8612901 100644
>     end

I would do `system(ENV['NIX_POST_EXTRACT_FILES_HOOK'], gem_dir)` instead to avoid problems with shell interpolation
