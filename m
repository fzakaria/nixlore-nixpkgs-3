From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes kubectl cp path traversal on Windows allows arbitrary file writes
Date: Sat, 26 Dec 2026 15:49:30 +0000
Message-ID: <568133.c8097014376@nixpkgs.nixlore.dev>
In-Reply-To: <568133@nixpkgs.nixlore.dev>
References: <568133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568133#issuecomment-8097014376
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue only affects kubectl clients running on Windows.

Our kubectl is only being built for `platforms.unix` -> Closing.
