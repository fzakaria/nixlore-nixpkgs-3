From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.redshift: Enable auto-restart
Date: Sun, 29 Dec 2013 17:24:45 +0000
Message-ID: <1425.c31320985@nixpkgs.nixlore.dev>
In-Reply-To: <1425@nixpkgs.nixlore.dev>
References: <1425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1425#issuecomment-31320985
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If redshift depends on display-manager being fully started, maybe it should have `after = [ "display-manager.service" ];`?
