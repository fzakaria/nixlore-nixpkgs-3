From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warn differently about collisions of identical paths
Date: Sat, 02 Jun 2018 18:28:28 +0000
Message-ID: <41144.c394107052@nixpkgs.nixlore.dev>
In-Reply-To: <41144@nixpkgs.nixlore.dev>
References: <41144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41144#issuecomment-394107052
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, pushed a new version that still prints a message for identical collisions.

Am I correct that collisions of identical files will now always be printed, and collisions of other files conditionally? That seems a bit weird.
