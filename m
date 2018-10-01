From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: remove unused vendored Gemfile{,.lock}
Date: Mon, 01 Oct 2018 09:27:07 +0000
Message-ID: <47519.rc221544369@nixpkgs.nixlore.dev>
In-Reply-To: <47519.rc221427220@nixpkgs.nixlore.dev>
References: <47519@nixpkgs.nixlore.dev> <47519.rc221427220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47519#discussion_r221544369
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/.gitignore b/pkgs/development/tools/vagrant/.gitignore
> @@ -0,0 +1,2 @@
> +/Gemfile
> +/Gemfile.lock

I think the files showing up in the diff would be enough indication. Putting files somebody *might* accidentally copy into the repo in the gitignore seems like quite a can of worms to open :P
