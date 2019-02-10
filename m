From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Sun, 10 Feb 2019 07:49:45 +0000
Message-ID: <42838.c462111355@nixpkgs.nixlore.dev>
In-Reply-To: <42838@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-462111355
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elco didn t want this to leak. Instead of using the alias 'no' you can also pass the submodule directly: SND={answer="n";}
