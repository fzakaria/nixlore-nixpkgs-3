From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking frameworks on macOS fails in sandboxed mode
Date: Mon, 28 May 2018 22:15:19 +0000
Message-ID: <41099.c392610773@nixpkgs.nixlore.dev>
In-Reply-To: <41099@nixpkgs.nixlore.dev>
References: <41099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41099#issuecomment-392610773
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need multiple users for build separation, otherwise running multiple builds at the same time would be a security issue. Using `/tmp` is fine, just requires using unique names are used to avoid possible conflicts.

Yes, this is a valid issue and thinking about this again gave me an idea for a possible solution.
