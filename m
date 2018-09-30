From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes - kubelet fails to run zfs when nixos on zfs root
Date: Sun, 30 Sep 2018 22:20:53 +0000
Message-ID: <47568.c425756793@nixpkgs.nixlore.dev>
In-Reply-To: <47568@nixpkgs.nixlore.dev>
References: <47568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47568#issuecomment-425756793
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry. Realized there was in fact ```services.kubernetes.path``` which solves this problem. Closing.
