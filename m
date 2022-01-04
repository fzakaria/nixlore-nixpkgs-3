From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox missing Narrate feature
Date: Tue, 04 Jan 2022 12:24:57 +0000
Message-ID: <78880.c1004764844@nixpkgs.nixlore.dev>
In-Reply-To: <78880@nixpkgs.nixlore.dev>
References: <78880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-1004764844
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `env NSPR_LOG_MODULES=all:5 NSPR_LOG_FILE=moz.log LD_LIBRARY_PATH=(nix-build -A speechd --no-out-link)/lib firefox --no-remote -p` for the testing (run in Nixpkgs with the patched speechd).
