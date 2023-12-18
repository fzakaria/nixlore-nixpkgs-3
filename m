From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth allowing users to define own ssh pubkey
Date: Mon, 18 Dec 2023 12:04:01 +0000
Message-ID: <31611.c1860306963@nixpkgs.nixlore.dev>
In-Reply-To: <31611@nixpkgs.nixlore.dev>
References: <31611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31611#issuecomment-1860306963
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@musjj As far as I know, there isn't any other downsides. However, IMO it's a big downside that a normal user can't determine which ssh key should be used to connect to its account.
