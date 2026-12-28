From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemctl-tui: 0.7.0 -> 0.8.0
Date: Mon, 28 Dec 2026 08:33:19 +0000
Message-ID: <547906.c8144393503@nixpkgs.nixlore.dev>
In-Reply-To: <547906@nixpkgs.nixlore.dev>
References: <547906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547906#issuecomment-8144393503
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should there be a second package, systemctl-gui?

Yes for instance. It could be an override for instance: `systemctl-tui.override { withGui = true; }`.
(if the code-base / recipe is common enough.
