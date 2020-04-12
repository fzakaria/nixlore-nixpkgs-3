From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium-vaapi: init
Date: Sun, 12 Apr 2020 15:56:57 +0000
Message-ID: <85076.c612637388@nixpkgs.nixlore.dev>
In-Reply-To: <85076@nixpkgs.nixlore.dev>
References: <85076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85076#issuecomment-612637388
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hyperfekt VA-API disabled by default because this broke video playback on radeon cards.
Need to work on it.

See this commit: https://github.com/NixOS/nixpkgs/commit/233e551674aa1986a163ad1096f235ebfd1353ac
Issue: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-477906724
