From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom STA driver scan always returns 0 wireless networks
Date: Fri, 11 Jan 2019 10:15:58 +0000
Message-ID: <39151.c453466324@nixpkgs.nixlore.dev>
In-Reply-To: <39151@nixpkgs.nixlore.dev>
References: <39151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39151#issuecomment-453466324
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am in a similar situation. Broadcom drivers would generate errors in dmesg and could not connect to some APs (while working on others). I ended up using the open source b43 driver which now connects fine but from times to times "lose the connection" (not sure what happens but I dont get any new info) so I have to force a reconnect.
