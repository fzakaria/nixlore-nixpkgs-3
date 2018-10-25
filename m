From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [18.03] Security backport for fuse (CVE-2018-10906)
Date: Thu, 25 Oct 2018 07:42:06 +0000
Message-ID: <48757.c432947768@nixpkgs.nixlore.dev>
In-Reply-To: <48757@nixpkgs.nixlore.dev>
References: <48757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48757#issuecomment-432947768
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could settle for setting:
```nix
meta.knownVulnerabilities = [ "CVE-2018-10906: vulnerable to a restriction bypass when SELinux is active." ];
```
