From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Pass --build --host on non-arm
Date: Sun, 20 Aug 2017 05:13:08 +0000
Message-ID: <28374.c323564124@nixpkgs.nixlore.dev>
In-Reply-To: <28374@nixpkgs.nixlore.dev>
References: <28374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28374#issuecomment-323564124
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`system` is `armv7l-linux` with no other configuration.

> Moreover, we want to move towards always passing all 3, 

What is the concrete benefit of doing that in the normal (non-cross-compiling case)? To me that sounds like asking for trouble by wandering off the path tested by most people (and previous nixpkgs versions) as is evident by binutils somehow building itself in a way that actually can't link anything...
