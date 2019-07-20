From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: drop tomcat-connector httpd subservice
Date: Sat, 20 Jul 2019 16:51:49 +0000
Message-ID: <64052.c513482669@nixpkgs.nixlore.dev>
In-Reply-To: <64052@nixpkgs.nixlore.dev>
References: <64052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64052#issuecomment-513482669
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this broke eval (nixos:trunk-combined)

```
[...]

error: getting status of '/nix/store/2gzyvv5bbapcs0y63swz9l359l42529r-source/nixos/modules/services/web-servers/apache-httpd/tomcat-connector.nix': No such file or directory
(use '--show-trace' to show detailed location information)
```
