From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a containerd module
Date: Tue, 07 Aug 2018 08:36:20 +0000
Message-ID: <34402.c410979496@nixpkgs.nixlore.dev>
In-Reply-To: <34402@nixpkgs.nixlore.dev>
References: <34402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34402#issuecomment-410979496
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens I need to updated the module to be able to add some additionnal `packages` in the service path… This will be useful when using `containerd` with additionnal runtime (other than `runc`)
