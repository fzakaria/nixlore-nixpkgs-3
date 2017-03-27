From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos unstable will not build firefox or firefox-esr
Date: Mon, 27 Mar 2017 11:56:32 +0000
Message-ID: <23720.c289431949@nixpkgs.nixlore.dev>
In-Reply-To: <23720@nixpkgs.nixlore.dev>
References: <23720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23720#issuecomment-289431949
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If tests block the channel, how could FF 52 get into the channel when it wouldn't even build?

Were the segfaults related to #23857 ?

Anyway, seems fixed now. Latest channel update has nss 3.28.3 and updated icu and sqlite, and FF is available from hydra.
