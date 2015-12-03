From: "TimoMeijer" <TimoMeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displayManager module: Add assertion to have at least one session
Date: Thu, 03 Dec 2015 10:08:56 +0000
Message-ID: <11425.c161580256@nixpkgs.nixlore.dev>
In-Reply-To: <11425@nixpkgs.nixlore.dev>
References: <11425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11425#issuecomment-161580256
X-GitHub-Login: TimoMeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I've added a mkIf to prevent the assertion when X is disabled
