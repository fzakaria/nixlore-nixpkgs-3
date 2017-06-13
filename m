From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix parsing @args.rsp compiler arguments
Date: Tue, 13 Jun 2017 13:32:52 +0000
Message-ID: <25205.c308117048@nixpkgs.nixlore.dev>
In-Reply-To: <25205@nixpkgs.nixlore.dev>
References: <25205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25205#issuecomment-308117048
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you upload an .rsp on https://gist.github.com/ ?
I observed that by far the slowest operation in the parser is array extension: `rsp+=("$arg")`. Maybe there is a simple way to optimize it.
