From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird memory leak.
Date: Wed, 28 Feb 2018 22:05:19 +0000
Message-ID: <35963.c369399511@nixpkgs.nixlore.dev>
In-Reply-To: <35963@nixpkgs.nixlore.dev>
References: <35963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35963#issuecomment-369399511
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, over time the display will freeze, thus why it may be related to the GPU (AMDGPU) driver, or X.
However, even after restarting X, the memory leak stays.
