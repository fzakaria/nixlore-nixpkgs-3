From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skopeo: add wrapper
Date: Wed, 13 May 2020 07:39:59 +0000
Message-ID: <87659.c627808085@nixpkgs.nixlore.dev>
In-Reply-To: <87659@nixpkgs.nixlore.dev>
References: <87659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87659#issuecomment-627808085
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq No, Skopeo will not read the `/etc/containers/storage.conf` file anymore (as it is already the case for the default policy file).
