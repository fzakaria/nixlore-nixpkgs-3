From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel: wrap to keep java available at runtime
Date: Wed, 01 Mar 2017 21:30:29 +0000
Message-ID: <23288.c283476529@nixpkgs.nixlore.dev>
In-Reply-To: <23288@nixpkgs.nixlore.dev>
References: <23288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23288#issuecomment-283476529
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I have run into that too.  I've been doing `nix-shell -p gcc --run "bazel build etc etc etc"` as a temporary workaround.
