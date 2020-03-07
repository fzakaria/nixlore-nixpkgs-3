From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt: remove
Date: Sat, 07 Mar 2020 13:39:01 +0000
Message-ID: <81860.c596089551@nixpkgs.nixlore.dev>
In-Reply-To: <81860@nixpkgs.nixlore.dev>
References: <81860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81860#issuecomment-596089551
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As there are [those CVEs](https://www.twistlock.com/labs-blog/breaking-out-of-coresos-rkt-3-new-cves/), an alternative is to just use `meta.knownVulnerabilities` for now :man_shrugging:
