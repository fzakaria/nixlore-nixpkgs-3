From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.3.4 -> 1.4.0
Date: Wed, 18 Mar 2020 04:55:01 +0000
Message-ID: <82822.r376563924@nixpkgs.nixlore.dev>
In-Reply-To: <82822@nixpkgs.nixlore.dev>
References: <82822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82822#pullrequestreview-376563924
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the releases, and it seems reasonable to me; the only change that might affect us is the monitor process and how that interacts with the NixOS module, but I don't think it should.  I'm not near a machine with syncthing right now - it'd be great if someone could test to confirm.
