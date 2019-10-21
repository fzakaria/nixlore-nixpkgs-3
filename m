From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: add patch for CVE-2019-16910
Date: Mon, 21 Oct 2019 10:50:10 +0000
Message-ID: <71452.c544460237@nixpkgs.nixlore.dev>
In-Reply-To: <71452@nixpkgs.nixlore.dev>
References: <71452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71452#issuecomment-544460237
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That package shouldn't have been bumped past 2.16 because that's the current stable branch. Reverted the bump and bumped to 2.16.3 to fix this issue. Thanks for looking into this!
