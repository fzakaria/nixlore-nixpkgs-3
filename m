From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: set zfsSupport false by default
Date: Fri, 03 Nov 2017 08:17:14 +0000
Message-ID: <30192.c341642722@nixpkgs.nixlore.dev>
In-Reply-To: <30192@nixpkgs.nixlore.dev>
References: <30192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30192#issuecomment-341642722
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc the test vms do not have internet access and thus they cannot build any package. Since my nixpkgs do not have grub2 with zfsSupport, the test vm tries to build it and fails.
