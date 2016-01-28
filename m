From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDL2 pkg-config requires x11.
Date: Thu, 28 Jan 2016 07:13:28 +0000
Message-ID: <12585.c176024000@nixpkgs.nixlore.dev>
In-Reply-To: <12585@nixpkgs.nixlore.dev>
References: <12585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12585#issuecomment-176024000
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotcha. Just had to set C_INCLUDE_PATH to the environment where everything is linked up for standard gcc to see it (and cgo in this case). Thanks, closing issue.
