From: "phenric26" <phenric26@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-podman-exporter: 2.0.0 -> 2.1.0
Date: Sun, 20 Dec 2026 03:13:47 +0000
Message-ID: <604917.r6427974249@nixpkgs.nixlore.dev>
In-Reply-To: <604917@nixpkgs.nixlore.dev>
References: <604917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604917#pullrequestreview-6427974249
X-GitHub-Login: phenric26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220031347.g4NuLVei7BDOrUihxS73FL1HeF_nZRAdsYEgCv7853s@z>

Approved.

Tested locally with `nixpkgs-review` on `x86_64-linux` (NixOS, `sandbox = true`):
  
- `prometheus-podman-exporter` builds cleanly.
- Verified `prometheus-podman-exporter --version` outputs `version=2.1.0`.
  
LGTM!

Reviewed-by: phenric26 <phenric26@users.noreply.github.com>
