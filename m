From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-journal-gatewayd.socket exists but is invalid when services.journald.enableHttpGateway = false
Date: Tue, 13 Jul 2021 20:16:19 +0000
Message-ID: <62766.c879372573@nixpkgs.nixlore.dev>
In-Reply-To: <62766@nixpkgs.nixlore.dev>
References: <62766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62766#issuecomment-879372573
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else stumbling on this, the option is called `services.journald.enableHttpGateway = true` now.
