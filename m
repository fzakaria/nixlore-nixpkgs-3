From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Made kernel config more customisable
Date: Sun, 04 Sep 2016 11:19:27 +0000
Message-ID: <18058.c244597406@nixpkgs.nixlore.dev>
In-Reply-To: <18058@nixpkgs.nixlore.dev>
References: <18058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18058#issuecomment-244597406
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i recently tried to compile usermode linux, and because nixos forces so many things to yes, i had to manually edit a fairly large chunk of the nixos config to make it even configure, this PR should solve a large chunk of that
