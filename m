From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.16.3 -> 1.17.7 - WIP
Date: Mon, 12 Dec 2016 18:46:37 +0000
Message-ID: <21093.c266515718@nixpkgs.nixlore.dev>
In-Reply-To: <21093@nixpkgs.nixlore.dev>
References: <21093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21093#issuecomment-266515718
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting close I think
```
This application failed to start because it could not find or load the Qt platform plugin "xcb".
```
I thought `wrapQtProgram` would solve finding plugins, but it didn't.
