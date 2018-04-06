From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 06 Apr 2018 20:06:51 +0000
Message-ID: <38483.c379362902@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379362902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38483&attempt_id=48049baf-3bc9-41c8-86aa-3f8caf5723ae)

Attempted: beancount, bonfire, buku, home-assistant, mitmproxy, mkdocs, octoprint, pubs, python

Partial log (click to expand)
```
Requirement already satisfied: future in /nix/store/ahz20n8wzx6m8v3mfsn1nqnp5i4cw826-python2.7-future-0.16.0/lib/python2.7/site-packages (from OctoPrint==1.3.6)
Requirement already satisfied: websocket-client in /nix/store/izx1aqyci75sfgkz1qvqbxgl6772m9p3-python2.7-websocket_client-0.47.0/lib/python2.7/site-packages (from OctoPrint==1.3.6)
Requirement already satisfied: requests in /nix/store/ai4yd3bkaffifpcmhzmjwsvm7vh5bkyl-python2.7-requests-2.18.4/lib/python2.7/site-packages (from OctoPrint==1.3.6)
Requirement already satisfied: python-dateutil in /nix/store/kkxdsbad4wvbysjx0pkhc91g3sid6a9f-python2.7-python-dateutil-2.7.2/lib/python2.7/site-packages (from OctoPrint==1.3.6)
Requirement already satisfied: monotonic<1.4,>=1.3 in /nix/store/8jyh42p14dcfc4xzhf9fp6afg7pvy97y-python2.7-monotonic-1.3/lib/python2.7/site-packages (from OctoPrint==1.3.6)
Collecting futures<3.2,>=3.1.1 (from OctoPrint==1.3.6)
  Could not find a version that satisfies the requirement futures<3.2,>=3.1.1 (from OctoPrint==1.3.6) (from versions: )
No matching distribution found for futures<3.2,>=3.1.1 (from OctoPrint==1.3.6)
builder for '/nix/store/a9h0bqx0xmx1ww2348q9wjb32graykk6-OctoPrint-1.3.6.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/38m2zca50rkjim776rdwjpxxsdg7nrj3-bonfire-unstable-2017-01-19.drv', '/nix/store/a9h0bqx0xmx1ww2348q9wjb32graykk6-OctoPrint-1.3.6.drv' failed
```
