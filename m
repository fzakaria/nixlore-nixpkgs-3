From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule appears to fail to find a mod file, even when the go build/go install/go mod download works
Date: Sun, 06 Oct 2024 12:21:04 +0000
Message-ID: <75926.c2395419725@nixpkgs.nixlore.dev>
In-Reply-To: <75926@nixpkgs.nixlore.dev>
References: <75926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75926#issuecomment-2395419725
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be working fine for `vendorHash = lib.fakeHash`. Has anyone a reproducer for this on master?
