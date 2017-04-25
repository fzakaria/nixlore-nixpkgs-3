From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: Removed unneeded dependencies, update Lua to 5.3
Date: Tue, 25 Apr 2017 12:56:46 +0000
Message-ID: <25133.c297021114@nixpkgs.nixlore.dev>
In-Reply-To: <25133@nixpkgs.nixlore.dev>
References: <25133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25133#issuecomment-297021114
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build seems to proceed just fine without these (without disabling any optional features), and being transitive dependencies, I don't see why they'd need to be declared. @LebedevRI, want to weigh in on this one?
