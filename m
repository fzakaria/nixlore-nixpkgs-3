From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 19
Date: Wed, 25 Jan 2017 23:50:05 +0000
Message-ID: <22128.c275269578@nixpkgs.nixlore.dev>
In-Reply-To: <22128@nixpkgs.nixlore.dev>
References: <22128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22128#issuecomment-275269578
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're safe on the second qemu issue (CVE-2016-10028) because we don't build our qemu with `virtio-gpu-3d` enabled.
