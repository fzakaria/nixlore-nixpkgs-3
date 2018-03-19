From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Mon, 19 Mar 2018 15:48:54 +0000
Message-ID: <37252.c374260704@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#issuecomment-374260704
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I was thinking about this thing when I worked on https://github.com/NixOS/nixpkgs/pull/34444; I think we can shoe-horn both type systems together (e.g. support flat and deep checking, and a structured attr thing that isn't submodule).

@edolstra Right we all want an actual type system, but that's big change to wait on. I think as long as we keep just one "type system" in nixpkgs, it should be OK to extend it in conservative ways.
