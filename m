From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liferea can't play audio
Date: Fri, 27 Apr 2018 04:08:44 +0000
Message-ID: <39587.c384858297@nixpkgs.nixlore.dev>
In-Reply-To: <39587@nixpkgs.nixlore.dev>
References: <39587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39587#issuecomment-384858297
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the mp3 codec was actually previously in ugly, which liferea package does not depend on, so it did not have MP3 support before https://github.com/NixOS/nixpkgs/pull/38149.
