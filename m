From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx*: enable strictDeps and structuredAttrs for all versions
Date: Tue, 08 Dec 2026 09:02:05 +0000
Message-ID: <597569.c7511719160@nixpkgs.nixlore.dev>
In-Reply-To: <597569@nixpkgs.nixlore.dev>
References: <597569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597569#issuecomment-7511719160
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208090205.POYYSMXz3EdGaF6LHXHQwghLHGyqGoK_Eciq9YyoVXI@z>

In the previous jDK 27 PR we decided to make both these options always true in a later PR, target staging-next if there are too many rebuilds.
IMO we should simply remove previous workarounds, otherwise we will need another PR, and wait for another several weeks...
