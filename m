From: "JohnMolotov" <JohnMolotov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 27 Apr 2026 08:48:19 +0000
Message-ID: <513841.c4325516223@nixpkgs.nixlore.dev>
In-Reply-To: <513841@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#issuecomment-4325516223
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260427084819.CLLo1eDiNqogFKEc78sPzCVsPVi6XGH8CWLad740aQg@z>

@liberodark xrt not building on aarch64 makes sense, as it's a runtime for AMD (x86) hardware. I assume fastflowlm doesn't build on aarch64 due to requiring it as a dependency.
