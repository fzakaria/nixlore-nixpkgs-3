From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: builder doesn't stop if there are missing extra libraries
Date: Sat, 08 Nov 2014 00:24:19 +0000
Message-ID: <3532.c62235158@nixpkgs.nixlore.dev>
In-Reply-To: <3532@nixpkgs.nixlore.dev>
References: <3532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3532#issuecomment-62235158
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know. I noticed in the past that `eval "$configurePhase" && eval "$buildPhase"` goes through to build phase even if configure fails, maybe it is related. I think it still occurs, I will have to check later.
