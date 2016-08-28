From: "RubenAstudillo" <RubenAstudillo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clementine segfaults
Date: Sun, 28 Aug 2016 05:50:03 +0000
Message-ID: <10326.c242957867@nixpkgs.nixlore.dev>
In-Reply-To: <10326@nixpkgs.nixlore.dev>
References: <10326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10326#issuecomment-242957867
X-GitHub-Login: RubenAstudillo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the error down.  Somehow I got`nixos.clementine` without the `gstreamer-plugin-bad` codecs. Obviously I wouldn't play mp3 files!.
