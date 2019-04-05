From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP linuxPackages.sysdig: 0.24.2 -> 0.25
Date: Fri, 05 Apr 2019 11:23:17 +0000
Message-ID: <59006.c480240834@nixpkgs.nixlore.dev>
In-Reply-To: <59006@nixpkgs.nixlore.dev>
References: <59006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59006#issuecomment-480240834
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently we build gRPC as a static library, maybe we need to link against it in some other way (or maybe we should just buid a shared version)
