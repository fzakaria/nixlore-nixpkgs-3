From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: add extraInit option
Date: Sat, 29 Nov 2014 21:04:30 +0000
Message-ID: <5183.c64965204@nixpkgs.nixlore.dev>
In-Reply-To: <5183@nixpkgs.nixlore.dev>
References: <5183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5183#issuecomment-64965204
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's nixos merger, you have `mkOrder` if you want to set order, but by default it should put at the end. extraInit or similar options are kinda too general, so i try to avoid them.
