From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: 0.6.0 -> 0.6.2
Date: Tue, 16 Jan 2018 19:27:14 +0000
Message-ID: <33945.c358076374@nixpkgs.nixlore.dev>
In-Reply-To: <33945@nixpkgs.nixlore.dev>
References: <33945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33945#issuecomment-358076374
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the build without sandboxing suceeds because it fetches `libuv` during the build.
