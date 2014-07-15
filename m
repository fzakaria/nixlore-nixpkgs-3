From: "wjlroe" <wjlroe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set ES_HOME for Elasticsearch
Date: Tue, 15 Jul 2014 15:45:08 +0000
Message-ID: <3284.c49051482@nixpkgs.nixlore.dev>
In-Reply-To: <3284@nixpkgs.nixlore.dev>
References: <3284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3284#issuecomment-49051482
X-GitHub-Login: wjlroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the service.elasticsearch sets this in the systemd config so don't need this in general (but on OS X, people will need to set that env var themselves because they presumably won't be using the systemd stuff)
