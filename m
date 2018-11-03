From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-network-daemon: systemd job type simple instead of oneshot
Date: Sat, 03 Nov 2018 15:16:06 +0000
Message-ID: <49692.r171330975@nixpkgs.nixlore.dev>
In-Reply-To: <49692@nixpkgs.nixlore.dev>
References: <49692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49692#pullrequestreview-171330975
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think so too.

All these services have been translated from upstream's systemd units and this one is indeed a "simple" service: https://github.com/GoogleCloudPlatform/compute-image-packages/blob/cd2a4042b2458347a485b993583bf29b674cdc15/google_compute_engine_init/systemd/google-network-daemon.service#L10

Reviewed-by: zimbatm <zimbatm@users.noreply.github.com>
