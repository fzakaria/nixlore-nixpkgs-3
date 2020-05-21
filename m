From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.0.403652.0509 -> 5.0.408598.0517
Date: Thu, 21 May 2020 05:35:24 +0000
Message-ID: <88170.c631891157@nixpkgs.nixlore.dev>
In-Reply-To: <88170@nixpkgs.nixlore.dev>
References: <88170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88170#issuecomment-631891157
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me, thanks. This derivation gets updated frequently but it's update doesn't land in Nixpkgs as fast. It has a `passthru.updateScript` but IIRC it's being run by humans right? Maybe we could setup something to update it faster?
