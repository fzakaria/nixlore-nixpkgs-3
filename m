From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: init at 0.7.1
Date: Wed, 04 Apr 2018 15:09:52 +0000
Message-ID: <38423.c378635381@nixpkgs.nixlore.dev>
In-Reply-To: <38423@nixpkgs.nixlore.dev>
References: <38423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38423#issuecomment-378635381
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/hf4jbx5q8s29vnhpf63ick63wmabnapc-heptio-ark-0.7.1-bin/bin/generate should be deleted in the package. It is only a build time artifact.
