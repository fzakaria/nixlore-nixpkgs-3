From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lilypond: broken build
Date: Wed, 21 Mar 2018 17:51:54 +0000
Message-ID: <37548.c375036952@nixpkgs.nixlore.dev>
In-Reply-To: <37548@nixpkgs.nixlore.dev>
References: <37548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37548#issuecomment-375036952
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 You mean the newer guile packages?  They all have `libtool` in their `propagatedBuildInputs`.
