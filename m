From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meson: Clean up build and infra
Date: Tue, 28 Apr 2020 14:19:11 +0000
Message-ID: <86080.c620637178@nixpkgs.nixlore.dev>
In-Reply-To: <86080@nixpkgs.nixlore.dev>
References: <86080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86080#issuecomment-620637178
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer so what i ended up doing is removing most of the items from `[binaries]` as 1) meson with my tiny patch will just grab from env vars, even during cross, and 2) that avoids `hasCC` altogether.
