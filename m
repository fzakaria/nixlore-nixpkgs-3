From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update docs for Nginx + ACME. Closes #20698.
Date: Tue, 20 Dec 2016 22:38:59 +0000
Message-ID: <21320.c268379870@nixpkgs.nixlore.dev>
In-Reply-To: <21320@nixpkgs.nixlore.dev>
References: <21320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21320#issuecomment-268379870
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It never calls `systemctl restart nginx.service` on postRun?
