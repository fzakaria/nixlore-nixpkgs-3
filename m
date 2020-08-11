From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm8-19.2.1 buildfix
Date: Tue, 11 Aug 2020 04:21:01 +0000
Message-ID: <87958.c671715717@nixpkgs.nixlore.dev>
In-Reply-To: <87958@nixpkgs.nixlore.dev>
References: <87958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87958#issuecomment-671715717
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think ofborg does not build with sandbox on macOS. Nixpkgs-review does. Is this an actual regression or has this been problem before? Is there a way to override where java modules are loaded from?
