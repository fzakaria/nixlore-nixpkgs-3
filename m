From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.7.0 -> 1.8.1
Date: Sat, 30 Nov 2019 15:27:15 +0000
Message-ID: <60826.c559982930@nixpkgs.nixlore.dev>
In-Reply-To: <60826@nixpkgs.nixlore.dev>
References: <60826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60826#issuecomment-559982930
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could someone add the security label to this PR?

Done.

Chasing the links to https://usn.ubuntu.com/4199-1/:

> libvpx did not properly handle certain malformed WebM media files. If an application using libvpx opened a **specially crafted WebM file, a remote attacker could cause a denial of service, or possibly execute arbitrary code**.
