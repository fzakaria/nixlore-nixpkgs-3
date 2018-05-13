From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sasview: fix build
Date: Sun, 13 May 2018 14:08:16 +0000
Message-ID: <40433.c388629520@nixpkgs.nixlore.dev>
In-Reply-To: <40433@nixpkgs.nixlore.dev>
References: <40433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40433#issuecomment-388629520
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you just fixed sasmodels, so that shouldn't be a problem any more. 
Since the aarch64 failure above is unrelated ( timeout building python), let's leave it as is and see if it builds on Hydra.
