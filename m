From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wayland locks on lack of networking
Date: Mon, 23 Dec 2019 20:37:44 +0000
Message-ID: <74306.c568575985@nixpkgs.nixlore.dev>
In-Reply-To: <74306@nixpkgs.nixlore.dev>
References: <74306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74306#issuecomment-568575985
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have done more investigation since reporting the bug initially. my machine locks up whenever I lose my wifi connection. I have tried swapping network cards, and kernels now. seems to be directly related wayland.
