From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update shiboken2 (eventually)
Date: Fri, 06 Mar 2020 13:56:49 +0000
Message-ID: <81894.c595778581@nixpkgs.nixlore.dev>
In-Reply-To: <81894@nixpkgs.nixlore.dev>
References: <81894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81894#issuecomment-595778581
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the patch is trivial to change.  We still need to replace the whole `if (needsGppInternalHeaders()) {}` block.
