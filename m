From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Fri, 15 Jul 2022 14:16:10 +0000
Message-ID: <81418.c1185590491@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-1185590491
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also @azahi, could you see if packaging rizin2 could be close to the same as radare2?

rizin (w/ Cutter) and radare2 (w/ Iaito) are very different in terms of dependencies and build systems both in the backend and frontend. I don't think it would be possible to somehow _unify_ them.
