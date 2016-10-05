From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 3
Date: Wed, 05 Oct 2016 22:35:22 +0000
Message-ID: <19253.c251819385@nixpkgs.nixlore.dev>
In-Reply-To: <19253@nixpkgs.nixlore.dev>
References: <19253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19253#issuecomment-251819385
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bash in stable will be fixed by: https://github.com/NixOS/nixpkgs/pull/19274
for master I would propose an update to 4.4: 

**Update** 4.4 was already merged into staging in the past: https://github.com/NixOS/nixpkgs/pull/18676
It was later reverted for the non-interactive version -> there we need to upgrade bash as well 40a6918af379a8fa06661b5c229bff6101fb0784
@vcunat
