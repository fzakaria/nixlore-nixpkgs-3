From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/docker-containers.nix: enhance functionality
Date: Fri, 24 Jan 2020 18:09:51 +0000
Message-ID: <78366.c578239285@nixpkgs.nixlore.dev>
In-Reply-To: <78366@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366#issuecomment-578239285
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this. That's exactly what i was looking for. The only thing that bugs me a bit about all the current `image loading from file` solutions, is that you always have to remember the name  of the image in addition to the file. It would be amazing if it would be enough to only specify the file. Not sure if this can be implemented without extracting and repacking the whole image.
