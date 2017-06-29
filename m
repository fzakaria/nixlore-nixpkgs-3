From: "jazmit" <jazmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: allow use of ports < 1024
Date: Thu, 29 Jun 2017 20:09:06 +0000
Message-ID: <26632.c312089830@nixpkgs.nixlore.dev>
In-Reply-To: <26632@nixpkgs.nixlore.dev>
References: <26632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26632#issuecomment-312089830
X-GitHub-Login: jazmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, using `AmbientCapabalities` works great, and avoids using root so I think this is a good solution.  Thanks for all the advice, I've definitely learned more about linux doing this PR!
