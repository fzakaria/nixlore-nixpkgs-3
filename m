From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: only on Linux
Date: Sun, 01 Apr 2018 03:44:33 +0000
Message-ID: <38280.c377741532@nixpkgs.nixlore.dev>
In-Reply-To: <38280@nixpkgs.nixlore.dev>
References: <38280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38280#issuecomment-377741532
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only happening if you have 'allowBroken = true;'. Still should be fixed, but for the time being it's an okay fix to just set 'allowBroken = false;'.
