From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add trusted computing components
Date: Tue, 22 Apr 2014 12:08:29 +0000
Message-ID: <2129.c41031838@nixpkgs.nixlore.dev>
In-Reply-To: <2129@nixpkgs.nixlore.dev>
References: <2129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2129#issuecomment-41031838
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Updated this branch to fix the issues you identified.

I've removed the racm and sinit files as they are typically not required on a modern system and I can't be bothered to get the files uploaded to tarballs.nixos.org.
