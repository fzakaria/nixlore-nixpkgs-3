From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Credstash not runnable as an application
Date: Thu, 04 Oct 2018 07:05:24 +0000
Message-ID: <47751.c426908165@nixpkgs.nixlore.dev>
In-Reply-To: <47751@nixpkgs.nixlore.dev>
References: <47751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47751#issuecomment-426908165
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick thought - try building it with ```dontWrapPythonPrograms = true;``` and see if that does the trick.
