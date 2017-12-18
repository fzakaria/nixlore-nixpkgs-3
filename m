From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackage.firebase-tools: init at 3.9.1
Date: Mon, 18 Dec 2017 05:05:33 +0000
Message-ID: <23931.c352327035@nixpkgs.nixlore.dev>
In-Reply-To: <23931@nixpkgs.nixlore.dev>
References: <23931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23931#issuecomment-352327035
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the authority to decide how to fix `node-packages-v*.nix` but if you want to try reducing the diff, try `checkout` latest version of these files from `master` and rerun `generate.sh`.
