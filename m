From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.2.2 -> 2.2.3
Date: Sat, 11 Aug 2018 02:38:11 +0000
Message-ID: <44669.r145433804@nixpkgs.nixlore.dev>
In-Reply-To: <44669@nixpkgs.nixlore.dev>
References: <44669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44669#pullrequestreview-145433804
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `urh_cli` binary works just fine.

The Qt-based `urh` won't start due to mis-matched Qt platform plugins, but it's probably right to expect that it would work.

Reviewed-by: samueldr <samueldr@users.noreply.github.com>
