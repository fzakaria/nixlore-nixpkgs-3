From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] @vue/cli: init at 3.0.1
Date: Thu, 23 Aug 2018 21:49:59 +0000
Message-ID: <45456.rc212468354@nixpkgs.nixlore.dev>
In-Reply-To: <45456.rc211917725@nixpkgs.nixlore.dev>
References: <45456@nixpkgs.nixlore.dev> <45456.rc211917725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45456#discussion_r212468354
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
> @@ -14,6 +14,7 @@
>  , "sloc"
>  , "vue-cli"
>  , "swagger"
> +, "@vue/cli"

Here it says we should stick to the latest LTS: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/node.section.md which is 8_x
