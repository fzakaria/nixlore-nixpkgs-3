From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable gambit/gerbil on darwin
Date: Tue, 27 Mar 2018 02:27:32 +0000
Message-ID: <37895.c376375336@nixpkgs.nixlore.dev>
In-Reply-To: <37895@nixpkgs.nixlore.dev>
References: <37895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37895#issuecomment-376375336
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's failing because ofborg is currently configured with [1800s build timeout](https://github.com/NixOS/ofborg/issues/23#issuecomment-352188895). I can definitively build it on darwin.
