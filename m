From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Upstream Dependencies are Offline or Their Declared hash Differs from Actual hash
Date: Sun, 22 Nov 2015 13:37:19 +0000
Message-ID: <11177.c158760092@nixpkgs.nixlore.dev>
In-Reply-To: <11177@nixpkgs.nixlore.dev>
References: <11177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11177#issuecomment-158760092
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Our manifest files are superseded by binary caches nowadays.
- The nixpkgs-channels repository are just branches pointing into versions of nixpkgs repository that were put into the binary cache (after builds and tests succeeded). Therefore the two repositories are "used the same way". Our binary cache is one and shared by all channels/branches.
