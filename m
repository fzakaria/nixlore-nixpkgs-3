From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Wed, 15 Apr 2020 08:33:48 +0000
Message-ID: <84189.c613899592@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-613899592
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that right now it takes up to 4GB of ram to the a full evaluation including `meta` in `nixpkgs-review`. This is quite a lot for a tool that is supposed to run on every contributors machine.
