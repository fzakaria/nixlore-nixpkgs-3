From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Factor out fetcher of Maven dependencies
Date: Mon, 30 Mar 2020 11:40:08 +0000
Message-ID: <83725.c605949205@nixpkgs.nixlore.dev>
In-Reply-To: <83725@nixpkgs.nixlore.dev>
References: <83725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83725#issuecomment-605949205
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we not have a script that takes a snapshot of the maven repository and all projects we need to fetch the dependencies from and generates fixed input derivations for all of them?
