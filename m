From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Thu, 27 Nov 2025 09:13:22 +0000
Message-ID: <81418.c3584864228@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-3584864228
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- BloodHound-CE: https://github.com/NixOS/nixpkgs/pull/461387 (already merged)
- Neo4j 4.x: https://github.com/NixOS/nixpkgs/pull/465533 (required by BloodHound-CE; 5.x won't work)
- RustHound-CE: https://github.com/NixOS/nixpkgs/pull/465538
---
- pspy: https://github.com/NixOS/nixpkgs/pull/465624
