From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Wed, 19 Sep 2018 02:14:22 +0000
Message-ID: <45960.c422624090@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-422624090
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the mac build problems are fixed. Still a surprising 595 failures, against 583 on aarch64! I wouldn't be surprised if there were other transient failures, or something huge and easy to fix on Darwin.

 * https://gist.github.com/samueldr/3af9f953a2485907ecfc1a2db0bcfacb
