From: "yodaldevoid" <yodaldevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus: promtool will not be built
Date: Thu, 24 Dec 2026 13:21:51 +0000
Message-ID: <499813.c8034293990@nixpkgs.nixlore.dev>
In-Reply-To: <499813@nixpkgs.nixlore.dev>
References: <499813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499813#issuecomment-8034293990
X-GitHub-Login: yodaldevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is a separate CLI issue, but when trying to run `promtool` without `prometheus.cli` installed it will be suggested to run `nix-shell -p prometheus`. It would be enough if this instead suggested running `nix-shell -p prometheus.cli`.
