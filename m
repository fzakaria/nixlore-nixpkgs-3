From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Make GHC work on armv7l-linux
Date: Tue, 09 Jan 2018 18:53:15 +0000
Message-ID: <33405.c356378800@nixpkgs.nixlore.dev>
In-Reply-To: <33405@nixpkgs.nixlore.dev>
References: <33405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33405#issuecomment-356378800
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, I didn't review this in time. `stdenv.is*` is very confusing in terms of cross cause we don't know whether we are referring to the build or host platforms.
