From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.8.5 -> 0.8.8, refactored
Date: Thu, 21 Dec 2017 11:53:20 +0000
Message-ID: <32924.c353332686@nixpkgs.nixlore.dev>
In-Reply-To: <32924@nixpkgs.nixlore.dev>
References: <32924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32924#issuecomment-353332686
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I think it's ready for squash and merge. Do you agree? Or can you convince me to not use buildPythonApplication?

Basically the issue lies in semantics, speechd is not a python application with a binary component, it is a library with a python helper.
