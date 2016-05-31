From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv fails to build on darwin
Date: Tue, 31 May 2016 20:58:19 +0000
Message-ID: <15881.c222818408@nixpkgs.nixlore.dev>
In-Reply-To: <15881@nixpkgs.nixlore.dev>
References: <15881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15881#issuecomment-222818408
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin @ttuegel stdenv not building is quite a blocker - any chance we could revert this for now until we have a real solution? I don't understand anything about the details but it appears to be "only" an optimization to avoid some guess work so losing that for a bit might not be that bad?
