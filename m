From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: remove unused vendored Gemfile{,.lock}
Date: Sat, 29 Sep 2018 13:31:09 +0000
Message-ID: <47519.rc221428296@nixpkgs.nixlore.dev>
In-Reply-To: <47519.rc221427220@nixpkgs.nixlore.dev>
References: <47519@nixpkgs.nixlore.dev> <47519.rc221427220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47519#discussion_r221428296
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/.gitignore b/pkgs/development/tools/vagrant/.gitignore
> @@ -0,0 +1,2 @@
> +/Gemfile
> +/Gemfile.lock

with the update script this would be become unnecessary.
