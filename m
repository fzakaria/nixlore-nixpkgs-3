From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] matrix-synapse: 0.34.1.1 -> 0.99.0
Date: Wed, 06 Feb 2019 15:06:12 +0000
Message-ID: <55320.c461056137@nixpkgs.nixlore.dev>
In-Reply-To: <55320@nixpkgs.nixlore.dev>
References: <55320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55320#issuecomment-461056137
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we are at updating the NixOS service, as synapse will require a valid certificate soon, might be a good idea to add the new [certificate reloading via SIGHUP](https://github.com/matrix-org/synapse/blob/master/docs/MSC1711_certificates_FAQ.md#how-do-i-tell-synapse-to-reload-my-keyscertificates-after-i-replace-them) as `ExecReload` for the service for easy use with letsencrypt.
