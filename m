From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Tue, 29 Oct 2019 13:00:03 +0000
Message-ID: <71291.c547407126@nixpkgs.nixlore.dev>
In-Reply-To: <71291@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#issuecomment-547407126
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure happens since we updated setuptools. If I am correct it is due to https://github.com/pypa/setuptools/pull/1847. Upstream packages (in this case certbot) needs to fix this.
