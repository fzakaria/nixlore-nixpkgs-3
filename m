From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] @vue/cli: init at 3.0.1
Date: Fri, 24 Aug 2018 06:54:30 +0000
Message-ID: <45456.rc212536169@nixpkgs.nixlore.dev>
In-Reply-To: <45456.rc212463940@nixpkgs.nixlore.dev>
References: <45456@nixpkgs.nixlore.dev> <45456.rc212463940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45456#discussion_r212536169
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
> @@ -14,6 +14,7 @@
>  , "sloc"
>  , "vue-cli"

@vue/cli is Vue CLI v3
vue-cli is Vue CLI v2

Even though v2 is deprecated, most users still use it, we must give them enough time to switch...
