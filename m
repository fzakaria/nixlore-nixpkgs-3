From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: added CUDA 8.0 specific patches
Date: Tue, 22 Nov 2016 15:52:09 +0000
Message-ID: <20631.c262278493@nixpkgs.nixlore.dev>
In-Reply-To: <20631@nixpkgs.nixlore.dev>
References: <20631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20631#issuecomment-262278493
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @flosse 
Build is failing only because it doesn't have enough memory on the machine. Just tested the sandbox'ed build on my machine
