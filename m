From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ZNC module
Date: Sat, 24 May 2014 17:44:58 +0000
Message-ID: <2582.c44094309@nixpkgs.nixlore.dev>
In-Reply-To: <2582@nixpkgs.nixlore.dev>
References: <2582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2582#issuecomment-44094309
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have it set to use user's home directory, `/home/$USER/.znc` directory, because that's what ZNC
docs describe. Also, I was thinking it would be neat to have this service for multiple users, to get multiple ZNC services on the same machine. It's not quite multi-service, but it's still possible to do that.

Do you recommend we use that var directory?
