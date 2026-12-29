From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.openafs: sign kernel module
Date: Tue, 29 Dec 2026 06:30:50 +0000
Message-ID: <605838.r6540993927@nixpkgs.nixlore.dev>
In-Reply-To: <605838@nixpkgs.nixlore.dev>
References: <605838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605838#pullrequestreview-6540993927
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ideally upstream would provide a way to use the normal `make modules_install` mechanism, which would also have saved us from other issues like #549401. But the upstream build system is overly complicated and slow to accept changes, so this is a fine interim solution.

Reviewed-by: andersk <andersk@users.noreply.github.com>
