From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerd fails to find containerd
Date: Sat, 10 Nov 2018 21:45:12 +0000
Message-ID: <50170.c437623671@nixpkgs.nixlore.dev>
In-Reply-To: <50170@nixpkgs.nixlore.dev>
References: <50170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50170#issuecomment-437623671
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, they did it again. I just asked them about this a couple months ago and they insisted it was a key part of how docker was packaged.

We should consider adding the `containerd` module in the open PR and having Docker use it, potentially. I am not fully sure of how it affects backward compatibility.
