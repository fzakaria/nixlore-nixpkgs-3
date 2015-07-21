From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ppl: build error
Date: Tue, 21 Jul 2015 14:14:00 +0000
Message-ID: <8455.c123327102@nixpkgs.nixlore.dev>
In-Reply-To: <8455@nixpkgs.nixlore.dev>
References: <8455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8455#issuecomment-123327102
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat probably it's missing the `stddef.h` include.
