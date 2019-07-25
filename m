From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 100 nixos-containers
Date: Thu, 25 Jul 2019 20:16:58 +0000
Message-ID: <65001.c515197928@nixpkgs.nixlore.dev>
In-Reply-To: <65001@nixpkgs.nixlore.dev>
References: <65001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65001#issuecomment-515197928
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kampfschlaefer my usecase: my company develops a Vulnerability scanner, some customers have 55000 hosts to scan. i work in QA and want to build a test environment with as many targets (containers with some services and an IP) as possible with not so expensive hardware.

We scan only 10 targets at a time, so only 10 containers are really active. The others just idle. So i think when the host can handle 10 containers, it should be able to handle 100000 as well (from the cpu load).
