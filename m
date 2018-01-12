From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine not executing most binaries
Date: Fri, 12 Jan 2018 14:33:39 +0000
Message-ID: <28504.c357253500@nixpkgs.nixlore.dev>
In-Reply-To: <28504@nixpkgs.nixlore.dev>
References: <28504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28504#issuecomment-357253500
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference: 32-bit OpenGL libraries are made available on 64-bit NixOS if the `hardware.opengl.driSupport32Bit` is set to true.
