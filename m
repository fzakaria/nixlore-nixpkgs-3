From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow darwin to use binutils
Date: Mon, 25 Jan 2016 10:19:58 +0000
Message-ID: <12606.c174461451@nixpkgs.nixlore.dev>
In-Reply-To: <12606@nixpkgs.nixlore.dev>
References: <12606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12606#issuecomment-174461451
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, darwin wraps it somehow, but anyway, I believe the platforms should contain at least `unix`. (I'm not certain what cygwin uses ATM.) I pushed that instead. Thanks!
