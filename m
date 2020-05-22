From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-journal-gatewayd.socket exists but is invalid when services.journald.enableHttpGateway = false
Date: Fri, 22 May 2020 07:59:40 +0000
Message-ID: <62766.c632555460@nixpkgs.nixlore.dev>
In-Reply-To: <62766@nixpkgs.nixlore.dev>
References: <62766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62766#issuecomment-632555460
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp is this still applicable?

I'd personally be more in favour of option 2, and moving journal-gateway-specific stuff into a separate .nix file, similar to how it was handled with https://github.com/NixOS/nixpkgs/pull/87742.
