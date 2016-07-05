From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nologin error
Date: Tue, 05 Jul 2016 13:05:21 +0000
Message-ID: <16703.c230472326@nixpkgs.nixlore.dev>
In-Reply-To: <16703@nixpkgs.nixlore.dev>
References: <16703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16703#issuecomment-230472326
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second-one exposes the error of the first commit. For legacy reasons we also accept a path as an argument but if it's a package it should expose the shellPath passthru. I wrote all of that code initially so I'm quite confident of what code uses that util. I just like to send PRs just to make sure I didn't miss anything obvious.
