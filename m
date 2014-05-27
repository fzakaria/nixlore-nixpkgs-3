From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ZNC module
Date: Tue, 27 May 2014 03:41:18 +0000
Message-ID: <2582.c44233214@nixpkgs.nixlore.dev>
In-Reply-To: <2582@nixpkgs.nixlore.dev>
References: <2582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2582#issuecomment-44233214
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just looking into other pull-requests, and I found https://github.com/NixOS/nixpkgs/pull/2451 - very similar to this one.

That one only has one option, `services.znc.enable`, while this one offers many.

I made some changes inspired by that module, such as fully-specifying programs I use, and updated my commit
