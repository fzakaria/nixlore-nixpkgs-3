From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: fix linking problems
Date: Tue, 22 Oct 2019 18:45:29 +0000
Message-ID: <71326.c545100015@nixpkgs.nixlore.dev>
In-Reply-To: <71326@nixpkgs.nixlore.dev>
References: <71326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71326#issuecomment-545100015
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Taneb thank you for this. Could you please add a test for that behaviour to our `buildRustCrateTests` attribute? It should make it easier to refactor and update the `buildRustCrate` infrastructure in the future.
