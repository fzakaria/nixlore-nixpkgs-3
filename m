From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth allowing users to define own ssh pubkey
Date: Sun, 25 Feb 2024 20:59:59 +0000
Message-ID: <31611.c1963059627@nixpkgs.nixlore.dev>
In-Reply-To: <31611@nixpkgs.nixlore.dev>
References: <31611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31611#issuecomment-1963059627
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the option didn't exist when I wrote that. But it looks like that the new option pretty much solves this issue.

All that's left is setting a saner default for `authorizedKeysFiles`: https://github.com/NixOS/nixpkgs/pull/277626
