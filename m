From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_grsec.kernelHeaders: fix build
Date: Fri, 08 Apr 2016 12:08:31 +0000
Message-ID: <14530.c207402380@nixpkgs.nixlore.dev>
In-Reply-To: <14530@nixpkgs.nixlore.dev>
References: <14530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14530#issuecomment-207402380
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're already inputs of gcc, right? As long as they don't add anything to the build time closure, they can be unconditional.
