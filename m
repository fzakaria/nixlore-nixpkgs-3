From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teeworlds segfaults
Date: Wed, 10 Apr 2013 17:26:42 +0000
Message-ID: <447.c16188949@nixpkgs.nixlore.dev>
In-Reply-To: <447@nixpkgs.nixlore.dev>
References: <447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447#issuecomment-16188949
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat or @page , can you test with an intel card if it segfaults with mesa 9? I tested it with mesa 8.0.5 (newer than nixpkgs' master), and it crashes too.

I wonder if it's an X ddx problem, or a mesa problem.
