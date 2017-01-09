From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boo language fails to build on HEAD
Date: Mon, 09 Jan 2017 03:34:03 +0000
Message-ID: <16528.c271205982@nixpkgs.nixlore.dev>
In-Reply-To: <16528@nixpkgs.nixlore.dev>
References: <16528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16528#issuecomment-271205982
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit marking boo as broken says "With mono-4.0.4.1, the build fails with 1 non-fatal errors". I tried using `mono46` from nixos-unstable (mono version 4.6.0.182), and the boo build succeeds. banshee also succeeds in building against this boo, and at least starts up.
