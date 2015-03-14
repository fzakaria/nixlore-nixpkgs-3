From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Fully declarative modules
Date: Sat, 14 Mar 2015 01:28:29 +0000
Message-ID: <2563.c79650816@nixpkgs.nixlore.dev>
In-Reply-To: <2563@nixpkgs.nixlore.dev>
References: <2563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2563#issuecomment-79650816
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, this is something that I want to address at some point, in order to add logic at the level of the imports such as one module can claim to replace another one, but the `scopedImport` is not easy to understand.
