From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.5.0 -> 1.7.0
Date: Wed, 10 Jan 2018 19:20:31 +0000
Message-ID: <33532.c356707905@nixpkgs.nixlore.dev>
In-Reply-To: <33532@nixpkgs.nixlore.dev>
References: <33532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33532#issuecomment-356707905
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the sandbox testing on NixOS now and fixed the problem.
Darwin bot build might not be successful again but since dtools and dmd also had the same problem and building fine on Hydra this is not an issue.
