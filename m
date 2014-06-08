From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kernel 3.15 Update
Date: Sun, 08 Jun 2014 20:46:30 +0000
Message-ID: <2872.c45448050@nixpkgs.nixlore.dev>
In-Reply-To: <2872@nixpkgs.nixlore.dev>
References: <2872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2872#issuecomment-45448050
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose the testing kernel should always be the same as the mainline kernel, so we could make it a copy of the 3.15 expression. I was under the impression this was tracking the testing directory from kernel.org, which technically doesn't contain non-rc kernels.
