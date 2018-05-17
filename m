From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tigervnc doesn't build, claiming to not find wrapProgram
Date: Thu, 17 May 2018 14:46:45 +0000
Message-ID: <40654.c389892789@nixpkgs.nixlore.dev>
In-Reply-To: <40654@nixpkgs.nixlore.dev>
References: <40654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40654#issuecomment-389892789
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression is missing `makeWrapper` in `nativeBuildInputs`. It was probably previously propagated by one of the dependencies.
