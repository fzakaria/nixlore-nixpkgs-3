From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaylink: broken on xorg.server > 1.19.6
Date: Fri, 22 Nov 2019 15:40:57 +0000
Message-ID: <62871.c557581855@nixpkgs.nixlore.dev>
In-Reply-To: <62871@nixpkgs.nixlore.dev>
References: <62871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62871#issuecomment-557581855
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nshalman tested using `commit e89b21504f3e61e535229afa0b121defb52d2a50 (HEAD -> nixos-unstable, origin/nixos-unstable, origin/HEAD)`, but the result is a non-working monitor as shown below

![Ydn23kQ](https://user-images.githubusercontent.com/25955146/69439170-b001c800-0d46-11ea-8455-35030a4ab440.jpg)

Using a x230 USB 3.0 official docking station for that model and a DVI output.
Using it to get a third display (hooked two other up, using the normal docking station).

So I would still consider it broken sadly. What errors did you experience before the fixes you applied? The same ones as me?
