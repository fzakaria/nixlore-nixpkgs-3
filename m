From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Teamspeak 3: Add server package + service module
Date: Sat, 29 Mar 2014 12:20:17 +0000
Message-ID: <2056.c38994002@nixpkgs.nixlore.dev>
In-Reply-To: <2056@nixpkgs.nixlore.dev>
References: <2056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2056#issuecomment-38994002
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: Have corrected the license - probably want to get that changed that on the client expression as well

Re. `su`, was initially going to do just that, but then the preStart script wouldn't have the necessary permissions to run. Is there a better way of ensuring that the dataDir & logPath exist and have the correct ownership?
