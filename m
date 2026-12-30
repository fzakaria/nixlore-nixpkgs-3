From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: preserve string types in YAML manifests
Date: Wed, 30 Dec 2026 18:02:42 +0000
Message-ID: <608946.r6564315380@nixpkgs.nixlore.dev>
In-Reply-To: <608946@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946#pullrequestreview-6564315380
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, changes LGTM.

One thing though, please put the changes in two commits. The commit with changes to `nixos/modules/services/cluster/rancher/default.nix` should be prefixed with `nixos/rancher`, the other commit should have a `nixos/tests/rancher` prefix.
