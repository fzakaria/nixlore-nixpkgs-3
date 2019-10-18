From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] putty: 0.71 -> 0.73, fixing CVE-2019-17069
Date: Fri, 18 Oct 2019 20:37:22 +0000
Message-ID: <71270.c543932644@nixpkgs.nixlore.dev>
In-Reply-To: <71270@nixpkgs.nixlore.dev>
References: <71270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71270#issuecomment-543932644
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer it was easier than that - I just had to give it `darwin.apple_sdk.libs.utmp`.
