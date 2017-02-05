From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update docker compose
Date: Sun, 05 Feb 2017 12:10:21 +0000
Message-ID: <22201.c277515752@nixpkgs.nixlore.dev>
In-Reply-To: <22201@nixpkgs.nixlore.dev>
References: <22201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22201#issuecomment-277515752
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix @jgeerds got the following error when trying to install `docker-compose 1.10`
```
Collecting requests!=2.11.0,<2.12,>=2.6.1 (from docker-compose==1.10.0)
  Could not find a version that satisfies the requirement requests!=2.11.0,<2.12,>=2.6.1 (from docker-compose==1.10.0) (from versions: )
No matching distribution found for requests!=2.11.0,<2.12,>=2.6.1 (from docker-compose==1.10.0)
builder for ‘/nix/store/l3nr4pkyn4g8ik4d5gmv6cw8xp8r6yca-docker-compose-1.10.0.drv’ failed with exit code 1
```
