From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes 1.10.5 is unusable, auth is not working
Date: Thu, 12 Jul 2018 21:47:14 +0000
Message-ID: <43395.c404661233@nixpkgs.nixlore.dev>
In-Reply-To: <43395@nixpkgs.nixlore.dev>
References: <43395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43395#issuecomment-404661233
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and the dependency on eg. cfssl would be entirely optional, guarded by `mkIf cfg.easyCertSetup...`
