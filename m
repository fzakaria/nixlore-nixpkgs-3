From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Issue #6161 - Add tests for NixOS modules.
Date: Mon, 09 Feb 2015 19:52:09 +0000
Message-ID: <6242.c73577356@nixpkgs.nixlore.dev>
In-Reply-To: <6242@nixpkgs.nixlore.dev>
References: <6242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6242#issuecomment-73577356
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple, I did not knew about bats, and this script is simple enough for the moment that I do not have to care about a testing framework right now.

Also, if I were to use bats, then I will not be able to avoid repeating my-self with the `set --` bash trick, and instead of having one line per test I will have 4-5 lines.
