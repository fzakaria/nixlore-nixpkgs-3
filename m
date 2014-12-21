From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Sun, 21 Dec 2014 00:43:00 +0000
Message-ID: <5246.c67755729@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-67755729
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who can't wait here's updated version(force pushed) i've been working on. Really a lot of changes and i will not explain everything here, will write documentation in following days. With this service model, i'm able to create services not only for single host process managers, but also for cloud docker images and should cover most of the use cases.

Here is example definition of sal postgresql service: https://github.com/offlinehacker/nixpkgs/blob/services/services/databases/postgresql.nix
