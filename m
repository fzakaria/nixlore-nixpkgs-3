From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Sat, 19 Jan 2019 03:25:02 +0000
Message-ID: <44047.c455745410@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-455745410
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using

 * `quaternion` (Qt 5.12)
 * `wireshark-qt` (Qt 5.9)

I was able to validate this still works fine with the rebased commit. I am *assuming* 5.11 is fine since the patch didn't change and was fine, and is still fine with 5.12. The rebase was trivial; copying the patch for 5.12, fixing the minor changes.
