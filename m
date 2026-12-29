From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/victorialogs: switch from systemd-journal-upload to alloy
Date: Tue, 29 Dec 2026 14:46:03 +0000
Message-ID: <608920.r6546548452@nixpkgs.nixlore.dev>
In-Reply-To: <608920@nixpkgs.nixlore.dev>
References: <608920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608920#pullrequestreview-6546548452
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In NixOS, systemd is the standard. Given that, I don’t understand why you would want to move away from the systemd toolchain—especially here, of all places. It’s not as if you’re making it optional—which I could totally understand—but rather, you are explicitly replacing systemd-journal with Alloy. What do you gain by doing that?
