From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theia-ide: init at 1.78.100
Date: Mon, 05 Oct 2026 08:11:16 +0000
Message-ID: <561191.c5990613779@nixpkgs.nixlore.dev>
In-Reply-To: <561191@nixpkgs.nixlore.dev>
References: <561191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561191#issuecomment-5990613779
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005081116.FjA0iA1LbqLyqB2w4AMevJRcpvHLrFf-4jLWHwTo88g@z>

Seems like aarch64-darwin failed due to the relaxed sandbox, it succeeds with a strict one: https://github.com/chvp/nixpkgs-build-action/actions/runs/37280993669/job/111668804677
