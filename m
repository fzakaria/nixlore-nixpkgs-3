From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Tue, 26 Sep 2017 14:19:22 +0000
Message-ID: <25426.c332213511@nixpkgs.nixlore.dev>
In-Reply-To: <25426@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#issuecomment-332213511
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra is not running these tests, right?
Because I am getting what is mentioned in #29636 every time I try.

I tried teaching our `pullImage` / skopeo about certificates with ` --src-cert-dir='${pkgs.cacert}/etc/ssl/certs'` but that just seg-faults skopeo...

(I wanted to update K8s to 1.7.6 but without the tests I was not going to send a PR :D)
