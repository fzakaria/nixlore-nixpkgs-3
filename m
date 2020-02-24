From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule appears to fail to find a mod file, even when the go build/go install/go mod download works
Date: Mon, 24 Feb 2020 09:47:33 +0000
Message-ID: <75926.c590239649@nixpkgs.nixlore.dev>
In-Reply-To: <75926@nixpkgs.nixlore.dev>
References: <75926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75926#issuecomment-590239649
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai This is actually still an open issue (which I can reproduce), since `buildGoModule` indeed does not point out that the hash is wrong.
