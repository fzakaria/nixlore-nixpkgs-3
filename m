From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Thu, 12 Jan 2023 09:18:07 +0000
Message-ID: <63489.c1380026552@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-1380026552
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe as a radical solution, the baloo indexer can be just excluded when building NixOS KDE packages? And such build variant might be controlled in `configuration.nix`.
