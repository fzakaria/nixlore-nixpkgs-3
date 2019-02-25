From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: allow `iwd` as Wi-Fi backend
Date: Mon, 25 Feb 2019 20:24:53 +0000
Message-ID: <51803.c467169241@nixpkgs.nixlore.dev>
In-Reply-To: <51803@nixpkgs.nixlore.dev>
References: <51803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51803#issuecomment-467169241
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asymmetric I knew the service file was provided by iwd but still found it notable that networkmanager would start a service specifically named "net.connman.iwd".

Are iwd and connman related projects? If so then the "default" service just being named this way would of course make sense.
