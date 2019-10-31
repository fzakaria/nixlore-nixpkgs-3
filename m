From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zstd: add static option
Date: Thu, 31 Oct 2019 15:57:03 +0000
Message-ID: <72069.c548444459@nixpkgs.nixlore.dev>
In-Reply-To: <72069@nixpkgs.nixlore.dev>
References: <72069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72069#issuecomment-548444459
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it possible to build both shared & static in one common multi-outputs derivation (with CMake) ; and then install static lib in "static" output ?
