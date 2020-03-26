From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos-container: use systemd-run instead of nsenter"
Date: Thu, 26 Mar 2020 09:24:20 +0000
Message-ID: <83392.r381826964@nixpkgs.nixlore.dev>
In-Reply-To: <83392@nixpkgs.nixlore.dev>
References: <83392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83392#pullrequestreview-381826964
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be safe to revert since we don't have support for unprivileged containers yet anyway. Thanks for looking into it!
