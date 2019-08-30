From: "lebastr" <lebastr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: init at 3.5
Date: Fri, 30 Aug 2019 20:35:39 +0000
Message-ID: <67759.c526740980@nixpkgs.nixlore.dev>
In-Reply-To: <67759@nixpkgs.nixlore.dev>
References: <67759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67759#issuecomment-526740980
X-GitHub-Login: lebastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no such errors. How do you run a colmap? I have tested 
1. colmapWithCuda on the server without gui using command: 
`colmap automatic_reconstructor --image_path ./images/ --workspace_path ./`
2. colmap (without cuda) on my laptop:
`colmap gui`
