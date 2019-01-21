From: "icetan" <icetan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven builds are not documented in nixpgs manual
Date: Mon, 21 Jan 2019 20:33:54 +0000
Message-ID: <19741.c456192110@nixpkgs.nixlore.dev>
In-Reply-To: <19741@nixpkgs.nixlore.dev>
References: <19741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19741#issuecomment-456192110
X-GitHub-Login: icetan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to package Traccar which uses Maven. I'm quite lost how to write the derivation, so any help is greatly appreciated: #54309

@jluttine I made a PR (https://github.com/jluttine/nixpkgs/pull/1) on your fork with an example of how it could be written using [mavenix](https://github.com/icetan/mavenix).
