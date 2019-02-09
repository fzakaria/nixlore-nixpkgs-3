From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot change 'channels(root)' using NixOps
Date: Sat, 09 Feb 2019 10:44:13 +0000
Message-ID: <41316.c462033454@nixpkgs.nixlore.dev>
In-Reply-To: <41316@nixpkgs.nixlore.dev>
References: <41316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41316#issuecomment-462033454
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shkiv as explained the stateVersion has no impact on this. nixops will use whatever channel the user calling nixops has set.

nix-channel --add url-to-channel-you-want nixos

Please close this ticket or clarify why this is not working as expected.
