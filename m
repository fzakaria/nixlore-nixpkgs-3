From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PostGIS/GDAL/hdf4: Make unfree szip dependency optional.
Date: Thu, 06 Jul 2017 07:29:40 +0000
Message-ID: <27152.c313318651@nixpkgs.nixlore.dev>
In-Reply-To: <27152@nixpkgs.nixlore.dev>
References: <27152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27152#issuecomment-313318651
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I understand it's a rhetorical question, but indeed since the SHA-1 break there is no such reason that I am aware of, even assuming they are capable of storing the code correctly. Has anyone asked how they implement their storage layer? I suppose the assumption is that in a popular project there will be backups of the repository on the machines of developers, so it's probably not as good as one would wish.

 https://mikegerwitz.com/papers/git-horror-story could help.
