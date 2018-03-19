From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Mon, 19 Mar 2018 23:18:23 +0000
Message-ID: <37369.c374418458@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-374418458
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the "libcapsule problem" isn't solveable in any way, except by using libcapsule. The problem of a Nixpkgs app on non-NixOS loading a non-Nixpkgs OpenGL driver are the exactly the same problems that happen when a Nixpkgs x.y app loading a NixOS (x+1).z OpenGL driver. Or a proprietary game depending on a vendored dynamically linked libstdc++ on a NixOS OpenGL driver, for that matter.
