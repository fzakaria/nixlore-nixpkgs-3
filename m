From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-fan: init at 0.0.6
Date: Sun, 26 Jan 2020 18:40:29 +0000
Message-ID: <78474.r348397247@nixpkgs.nixlore.dev>
In-Reply-To: <78474@nixpkgs.nixlore.dev>
References: <78474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78474#pullrequestreview-348397247
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, I would split this into two commits:

```
pythonPackages.amdgpu-fan: init at 0.0.6
nixos/amdgpu-fan: init
```
