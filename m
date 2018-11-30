From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgcli: 2.0.0 -> 2.0.1
Date: Fri, 30 Nov 2018 08:25:07 +0000
Message-ID: <51269.c443127980@nixpkgs.nixlore.dev>
In-Reply-To: <51269@nixpkgs.nixlore.dev>
References: <51269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51269#issuecomment-443127980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51269&attempt_id=d8f6b5f6-7afb-4ccc-9a91-48909cdd3cd8)

Attempted: pgcli

Partial log (click to expand)
```
Requirement already satisfied: click>=4.1 in /nix/store/a96r9bi9nvnakpvqd70pspxwgj37585y-python2.7-click-6.7/lib/python2.7/site-packages (from pgcli==2.0.1) (6.7)
Requirement already satisfied: Pygments>=2.0 in /nix/store/h64i90whva4pjmfwnhkjwcfrzn1gky2r-python2.7-Pygments-2.2.0/lib/python2.7/site-packages (from pgcli==2.0.1) (2.2.0)
Requirement already satisfied: humanize>=0.5.1 in /nix/store/2gv3j1y4wiagpp0kjgsjfyr5b9mzgsmq-python2.7-humanize-0.5.1/lib/python2.7/site-packages (from pgcli==2.0.1) (0.5.1)
Requirement already satisfied: pgspecial>=1.11.2 in /nix/store/76q0by296l5h0b8jkrdk6yldwc290ah3-python2.7-pgspecial-1.11.2/lib/python2.7/site-packages (from pgcli==2.0.1) (1.11.2)
Requirement already satisfied: cli-helpers[styles]>=1.0.1 in /nix/store/d38aj3bsqyvcw10hymbbk3wdbgf14wl3-python2.7-cli_helpers-1.0.2/lib/python2.7/site-packages (from pgcli==2.0.1) (1.0.2)
Collecting prompt-toolkit<2.1.0,>=2.0.6 (from pgcli==2.0.1)
  Could not find a version that satisfies the requirement prompt-toolkit<2.1.0,>=2.0.6 (from pgcli==2.0.1) (from versions: )
No matching distribution found for prompt-toolkit<2.1.0,>=2.0.6 (from pgcli==2.0.1)
builder for '/nix/store/bdhpziipy0939srrp6bn4md0iwm34czn-pgcli-2.0.1.drv' failed with exit code 1
error: build of '/nix/store/bdhpziipy0939srrp6bn4md0iwm34czn-pgcli-2.0.1.drv' failed
```
