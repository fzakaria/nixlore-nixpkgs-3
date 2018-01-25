From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] kernel doc: explain how to configure custom kernel
Date: Thu, 25 Jan 2018 22:52:18 +0000
Message-ID: <29944.c360627518@nixpkgs.nixlore.dev>
In-Reply-To: <29944@nixpkgs.nixlore.dev>
References: <29944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29944#issuecomment-360627518
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto don't override `hostPlatform` on a derivation. That's not good. Just go straight to moving the config out of `hostPlatform` altogether, like you want it to be.
