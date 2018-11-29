From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modularity: Document the ability to use non-files in imports
Date: Thu, 29 Nov 2018 18:20:03 +0000
Message-ID: <50503.c442938893@nixpkgs.nixlore.dev>
In-Reply-To: <50503@nixpkgs.nixlore.dev>
References: <50503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50503#issuecomment-442938893
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For instance, I'm using it to generate NixOS systems for a number of machines, most of which differ only in their hostname.

Is this a bad idea? Should I do it some other way? I don't want to generate configuration.nix files for each of them; I'd rather have the machines all defined in a single file, one line per machine.
