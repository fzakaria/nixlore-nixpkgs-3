From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add services.prometheus.configText option
Date: Tue, 20 Dec 2016 23:53:29 +0000
Message-ID: <21323.c268393810@nixpkgs.nixlore.dev>
In-Reply-To: <21323@nixpkgs.nixlore.dev>
References: <21323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21323#issuecomment-268393810
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM from me. Is there an advantage in replacing the full config like you do over the `appendConfig` style we use in some other nix services?
