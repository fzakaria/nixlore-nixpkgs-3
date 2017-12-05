From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth allowing users to define own ssh pubkey
Date: Tue, 05 Dec 2017 11:16:35 +0000
Message-ID: <31611.c349274273@nixpkgs.nixlore.dev>
In-Reply-To: <31611@nixpkgs.nixlore.dev>
References: <31611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31611#issuecomment-349274273
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just thought of a backwards-compatible way to fix this: make a new setting `enablePAMSSHAuth` with the secure configuration, and make the `enableSSHAgentAuth` setting deprecated with a warning on every evaluation. Makes sense? @fpletz @GrahamcOfBorg
