From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using PROMP_COMMAND in programs.bash.promptInit stopped working in vte terminals
Date: Fri, 23 Aug 2019 14:09:55 +0000
Message-ID: <67312.c524330014@nixpkgs.nixlore.dev>
In-Reply-To: <67312@nixpkgs.nixlore.dev>
References: <67312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67312#issuecomment-524330014
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah thanks for testing @romildo. I can PR this now, I'd prefer to not make any changes to vte. Other distros are already stuck with downstream patches and eventually that's what it will amount too.
