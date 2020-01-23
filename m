From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/caddy: resync with upstream unit file
Date: Thu, 23 Jan 2020 12:58:17 +0000
Message-ID: <78360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78360
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

~~On ACME failure, instantly restarting Caddy will consume the rate limit within
10 seconds. Give the user a chance to resolve the failure.~~

Update the caddy service with some changes from [upstream](https://github.com/caddyserver/caddy/blob/master/dist/init/linux-systemd/caddy.service).

###### Things done

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78360
base-commit: ab6eebbe204836d04614ff70aa5f4f1d34ab0569
