From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: formating the config file
Date: Wed, 11 Mar 2020 04:46:31 +0000
Message-ID: <56286.c597442059@nixpkgs.nixlore.dev>
In-Reply-To: <56286@nixpkgs.nixlore.dev>
References: <56286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56286#issuecomment-597442059
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me add this script variant - https://github.com/nixcloud/nixcloud-webservices/blob/master/modules/web/webserver/lib/apache_check_config.nix#L8
Changed:
```
/\{/{ctx++;idx=1} -> /<[^\/]/{ctx++;idx=1}
/\}/{ctx--} -> /<\//{ctx--}
```
