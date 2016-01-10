From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-shell from a user account
Date: Sun, 10 Jan 2016 13:45:07 +0000
Message-ID: <5712.c170345985@nixpkgs.nixlore.dev>
In-Reply-To: <5712@nixpkgs.nixlore.dev>
References: <5712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5712#issuecomment-170345985
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m pretty sure it happened because the root dir was full. So not an error case that needs to be checked normall. :)
