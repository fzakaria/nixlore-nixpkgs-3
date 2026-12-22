From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Tue, 22 Dec 2026 07:14:17 +0000
Message-ID: <555814.c7940952070@nixpkgs.nixlore.dev>
In-Reply-To: <555814@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#issuecomment-7940952070
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for working on this

The latest rebase undoes several improvements from the 0.1.17 bump. The desktop app disappears from Linux menus after the first launch, the Darwin bundle is generated twice and both packages still conflict when installed together

Addressing these properly would require reworking much of the split, so I've followed up with #605884, where the desktop package reuses the CLI and its server directly

I'm closing this in favour of that PR and have credited you as co-author. Feel free to review it too
