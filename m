From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilation broken since using multiple outputs
Date: Tue, 19 Apr 2016 08:50:09 +0000
Message-ID: <14817.c211806070@nixpkgs.nixlore.dev>
In-Reply-To: <14817@nixpkgs.nixlore.dev>
References: <14817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14817#issuecomment-211806070
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it's the handling of `propagatedBuildOutputs` that's the problem.
