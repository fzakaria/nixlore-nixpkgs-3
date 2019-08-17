From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant doesn't build on master/unstable channels
Date: Sat, 17 Aug 2019 15:55:02 +0000
Message-ID: <66510.c522249151@nixpkgs.nixlore.dev>
In-Reply-To: <66510@nixpkgs.nixlore.dev>
References: <66510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66510#issuecomment-522249151
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libyaml 0.2.1 to 0.2.2 bump changed certain behavior affecting pyyaml. I suppose this in the end results in the issue we see here. This is for upstream to resolve.
