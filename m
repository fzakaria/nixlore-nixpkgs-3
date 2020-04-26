From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-installed Wine 5.0 fails to initialize OpenGL
Date: Sun, 26 Apr 2020 09:38:59 +0000
Message-ID: <85509.c619518621@nixpkgs.nixlore.dev>
In-Reply-To: <85509@nixpkgs.nixlore.dev>
References: <85509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85509#issuecomment-619518621
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl this might well be due to missing 32-bit OpenGL libraries. On NixOS you would solve this by setting `hardware.opengl.driSupport32Bit` to true, but I'm unsure how to do this with nixGL.
