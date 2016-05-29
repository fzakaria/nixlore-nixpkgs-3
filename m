From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 0.12.25 -> 0.13.4
Date: Sun, 29 May 2016 19:29:45 +0000
Message-ID: <15730.c222378131@nixpkgs.nixlore.dev>
In-Reply-To: <15730@nixpkgs.nixlore.dev>
References: <15730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15730#issuecomment-222378131
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pshendry, tried it out. I got this:

```
output path ‘/nix/store/k0jg6pqdmfca3vf5ql7gds4gfsdcsl51-syncthing’ has r:sha256 hash ‘06wy4iij48qkmnkh3caq8knpw4sq4yrrl9waxwxyx38cb69rhazh’ when ‘0aa0nqi0gmka5r5dzph4g51jlsy7w5q4ri8f4gy3qnma4pgp7pg2’ was expected
```

so for some reason hash of the git download has changed?

I changed the hash to 06wy… and it then installs and runs OK. All the old binaries in bin are created and the version string looks fine. If the hash is figured out I would like to see this merged.

Many thanks for your work on this @pshendry!
