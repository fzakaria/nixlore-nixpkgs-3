From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DMD (DRuntime & Phobos) as lib
Date: Tue, 05 Nov 2019 07:33:33 +0000
Message-ID: <72604.c549699090@nixpkgs.nixlore.dev>
In-Reply-To: <72604@nixpkgs.nixlore.dev>
References: <72604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72604#issuecomment-549699090
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JonathanILevi Can you please create a minimal example to reproduce the problem?

It's true that dynamic linking probably doesn't make much sense in NixOS for package building.
You seem to only want to build your project for development reasons it seems and you are talking about dynamic linking right?
