From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: forced change permissions
Date: Thu, 26 Dec 2019 12:37:26 +0000
Message-ID: <76174.c569051552@nixpkgs.nixlore.dev>
In-Reply-To: <76174@nixpkgs.nixlore.dev>
References: <76174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76174#issuecomment-569051552
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst correct worked with:
`Z '/var/spool/nginx/logs/*.log' 0650 nginx nginx - -`
