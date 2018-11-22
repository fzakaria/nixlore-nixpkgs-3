From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix/bitwig
Date: Thu, 22 Nov 2018 09:15:36 +0000
Message-ID: <50652.c440963157@nixpkgs.nixlore.dev>
In-Reply-To: <50652@nixpkgs.nixlore.dev>
References: <50652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50652#issuecomment-440963157
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as @worldofpeace pointed out there are some build configuration which are not correct, this was due to the fact, I used the build script for version 8 to build version 7. I fixed it by putting the build script of the older version 7 in place (from the git-history).
