From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Double quoting in program wrappers
Date: Mon, 08 Jan 2018 19:55:01 +0000
Message-ID: <33625.c356077535@nixpkgs.nixlore.dev>
In-Reply-To: <33625@nixpkgs.nixlore.dev>
References: <33625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33625#issuecomment-356077535
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, we added quoting to `makeWrapper` not long ago, and these must be some forgotten call sites... which we should fix now.
