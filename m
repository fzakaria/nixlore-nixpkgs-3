From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidiabl: 0.87 -> 2017-09-26
Date: Thu, 15 Mar 2018 13:40:41 +0000
Message-ID: <37100.c373378994@nixpkgs.nixlore.dev>
In-Reply-To: <37100@nixpkgs.nixlore.dev>
References: <37100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37100#issuecomment-373378994
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `nativeBuildInputs = kernel.moduleBuildDependencies;` and remove the libelf one. You can switch to my fork, it has a patch for that kernel warning.
