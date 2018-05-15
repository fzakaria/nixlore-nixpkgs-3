From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice starts with warnings
Date: Tue, 15 May 2018 10:59:22 +0000
Message-ID: <39831.c389127132@nixpkgs.nixlore.dev>
In-Reply-To: <39831@nixpkgs.nixlore.dev>
References: <39831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39831#issuecomment-389127132
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I try to fix in the wrapper things I can reproduce easily. And I don't want to complain to upstream about things I cannot reproduce, either… (also: I don't use NixOS mainline; and I think manipulating the environment that is needed only for LibreOffice could be reasonably done on the level of the wrapper — maybe optionally).

For example: apparently, even with the same restricted environment LibreOffice complains about locale and Perl doesn't. If I could reproduce that behaviour locally, I would have an opinion what is the saner way to debug and triage and maybe fix it…

If you are willing to do some more random experiments, maybe creating a completely fresh/empty user account and comparing the behaviour there could help localizing the difference…
