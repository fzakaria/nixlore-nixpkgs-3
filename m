From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox missing Narrate feature
Date: Tue, 04 Jan 2022 04:28:36 +0000
Message-ID: <78880.c1004521601@nixpkgs.nixlore.dev>
In-Reply-To: <78880@nixpkgs.nixlore.dev>
References: <78880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-1004521601
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`env LD_LIBRARY_PATH=$(nix-build -A speechd --no-out-link)/lib firefox` don't show Narrator button.  Also, `speechSynthesis.getVoices()` returns `[]`.
