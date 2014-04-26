From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybinder-3.0: Add package
Date: Sat, 26 Apr 2014 23:10:34 +0000
Message-ID: <2417.c41483742@nixpkgs.nixlore.dev>
In-Reply-To: <2417@nixpkgs.nixlore.dev>
References: <2417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2417#issuecomment-41483742
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor: That's correct. We probably ought to remove the gtk3 buildInput. I can send another PR for that, if that sounds good. A cursory look around turns up very few dependents, so I doubt much will need to be rebuilt.
