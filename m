From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lilypond: broken build
Date: Wed, 21 Mar 2018 13:16:47 +0000
Message-ID: <37548.c374932608@nixpkgs.nixlore.dev>
In-Reply-To: <37548@nixpkgs.nixlore.dev>
References: <37548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37548#issuecomment-374932608
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting 76bc1d3fae46f28dd28cad8bc998dba74d03285e seems to fix the build here. I'm not sure which part of the commit is causing the issue in the first place, and since the commit is supposed to fix some issues a straight-up revert is likely a wrong solution. Perhaps @Ericson2314 will be able to help?
