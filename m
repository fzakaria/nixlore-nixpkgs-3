From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PyWebDAV's davserver binary not working
Date: Tue, 02 Jun 2020 13:49:59 +0000
Message-ID: <71209.c637556165@nixpkgs.nixlore.dev>
In-Reply-To: <71209@nixpkgs.nixlore.dev>
References: <71209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71209#issuecomment-637556165
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might still be important to me. I have currently solved the problem by installing PyWebDAV from the 19.03 channel, using the technique described here:

https://stackoverflow.com/questions/48831392/how-to-add-nixos-unstable-channel-declaratively-in-configuration-nix

If this solution is safe (I only allow WebDAV connections from my local network) and if it continues working then for me this issue need not be solved.
