From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting network-manager.service breaks plasma-nm of running session
Date: Fri, 01 Feb 2019 17:35:07 +0000
Message-ID: <52984.c459802994@nixpkgs.nixlore.dev>
In-Reply-To: <52984@nixpkgs.nixlore.dev>
References: <52984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52984#issuecomment-459802994
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michaelpj The plasmoids are not the real problem here: While you can get the back with a `killall plasmashell && plasmashell`, re-establishing connections still won't work in cases where these require some credentials (e.g. WLAN passphrase) or backend services (e.g. WPA enterprise).
