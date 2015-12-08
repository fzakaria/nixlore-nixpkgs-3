From: "goodwillcoding" <goodwillcoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-openvpn uid conflicts with uid standard normal user
Date: Tue, 08 Dec 2015 16:47:14 +0000
Message-ID: <11317.c162941738@nixpkgs.nixlore.dev>
In-Reply-To: <11317@nixpkgs.nixlore.dev>
References: <11317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11317#issuecomment-162941738
X-GitHub-Login: goodwillcoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar ... I am pretty sure I know what is going on and I described it in the comment above: https://github.com/NixOS/nixpkgs/issues/11317#issue-119276121

Just let me know if you think the fix is ok:

nm-openvpn user and group should have their own ids/gids in ids.nix. If that is the case I will be happy to do a PR, please advise on the following though: do you want 2 PRs, one against master and one against release-15.09. Also do you want me to reflect the change in release notes somewhere.
