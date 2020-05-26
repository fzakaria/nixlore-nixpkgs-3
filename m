From: "Ferroin" <Ferroin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netadata: enable simple sandboxing
Date: Tue, 26 May 2020 11:47:05 +0000
Message-ID: <87867.c633975089@nixpkgs.nixlore.dev>
In-Reply-To: <87867@nixpkgs.nixlore.dev>
References: <87867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87867#issuecomment-633975089
X-GitHub-Login: Ferroin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Based on discussion with the rest of the packaging and SRE team, we are potentially interested having this sandboxing upstream, but don't currently have the time to add it ourselves. If you (or one of the other NixOS contributors) want to open a PR to add it (ideally with info about minimum required version of systemd and other such things), we'll be happy to review it and will probably merge it unless we determine that it would be too much effort to maintain on our end.
