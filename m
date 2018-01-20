From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Jupyterhub
Date: Sat, 20 Jan 2018 19:24:50 +0000
Message-ID: <31871.r90312179@nixpkgs.nixlore.dev>
In-Reply-To: <31871@nixpkgs.nixlore.dev>
References: <31871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31871#pullrequestreview-90312179
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
ERROR: JupyterHub requires Python version 3.4 or above.
builder for '/nix/store/7nx99i1gw60h56fwddyw3317k71iaxfi-python2.7-jupyterhub-0.8.1.drv' failed with exit code 1
error: build of '/nix/store/7nx99i1gw60h56fwddyw3317k71iaxfi-python2.7-jupyterhub-0.8.1.drv' failed
```

`jupyterhub` needs a
```
disabled = pythonOlder "3.4";
```
