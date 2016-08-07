From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello: Removes doCheck = false
Date: Sun, 07 Aug 2016 15:18:03 +0000
Message-ID: <17573.c238088245@nixpkgs.nixlore.dev>
In-Reply-To: <17573@nixpkgs.nixlore.dev>
References: <17573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17573#issuecomment-238088245
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's strange, as the only other change to that file was apparently unintentional and reverted in 2a28bc6691.

Let me set it to `true` again; it's better to run the tests.
