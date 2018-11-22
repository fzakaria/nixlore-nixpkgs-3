From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opera crashes when saving an image
Date: Thu, 22 Nov 2018 11:11:19 +0000
Message-ID: <47968.c440996912@nixpkgs.nixlore.dev>
In-Reply-To: <47968@nixpkgs.nixlore.dev>
References: <47968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47968#issuecomment-440996912
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I did what you said, but it just said that it was "not an ELF executable". 

Opera currently has not nativeBuildInputs. I added an entry 

`nativeBuildInputs = [ wrapGAppsHook]`

and added `, wrapGAppsHook` to e.g. line 5 of that file (something in the parameter list). 

Can you try yourself? Or propose something that does work?
