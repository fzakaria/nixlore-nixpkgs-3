From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rootston: Use an attribute set and the new keyboard configuration format
Date: Fri, 06 Apr 2018 19:35:31 +0000
Message-ID: <38401.c379355437@nixpkgs.nixlore.dev>
In-Reply-To: <38401@nixpkgs.nixlore.dev>
References: <38401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38401#issuecomment-379355437
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this PR due to 9db699e4a3cc307de51d9b90a1746e6b115efbbc and the linked issue. It was probably a bad idea from me to add this module in the first place (I thought it would be useful, but upstream stated that rootston isn't supposed to be packaged and we don't even have a module for Weston - I'll eventually remove this module). - Apologies
