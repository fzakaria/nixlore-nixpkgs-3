From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] staging-nixos-26.05 merge for 2027-01-01
Date: Sat, 02 Jan 2027 13:26:10 +0000
Message-ID: <610301.c8307877769@nixpkgs.nixlore.dev>
In-Reply-To: <610301@nixpkgs.nixlore.dev>
References: <610301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610301#issuecomment-8307877769
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes. the 26.05 channels went EOL yesterday.

normally this would've been merged next time kernel updates were shipped to 26.05, but given that that won't happen at all (no more kernel updates were released between the time the wrapper pr merge and 26.05 going EOL, and now there will be no more channel updates to 26.05), i went ahead and merged this, but you shouldn't expect that to reach the nixos channels.
