From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: use buildEnv for application, remove PYTHONPATH wrapper
Date: Tue, 16 Aug 2016 13:06:19 +0000
Message-ID: <16672.c240095419@nixpkgs.nixlore.dev>
In-Reply-To: <16672@nixpkgs.nixlore.dev>
References: <16672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16672#issuecomment-240095419
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps you could make the `bin` derivation just be another output of the `env` one, using `multiple-outputs` nix feature?
