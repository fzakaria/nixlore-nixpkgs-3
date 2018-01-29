From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage sometimes fails to build the image
Date: Mon, 29 Jan 2018 10:56:30 +0000
Message-ID: <34137.c361210055@nixpkgs.nixlore.dev>
In-Reply-To: <34137@nixpkgs.nixlore.dev>
References: <34137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34137#issuecomment-361210055
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like that `layer` was added to `passthru` in #19024, but without explanation. So maybe @adnelson still knows the reason for this change and can help?
