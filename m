From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoctor: Init at 1.5.4
Date: Mon, 02 May 2016 17:17:59 +0000
Message-ID: <15135.c216299516@nixpkgs.nixlore.dev>
In-Reply-To: <15135@nixpkgs.nixlore.dev>
References: <15135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15135#issuecomment-216299516
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed your suggestion and removed the asciidoctor-full attribute in favor to asciidoctor.
I also took the liberty to add the pdf and latex extensions. I don't use them but they are both popular, and somewhat essential to cover all the use cases.

Also, I would be grateful if you could look at how to prevent bundlerEnv from creating unwanted executables. Currently, one is created in the bin folder for every dependency, which is unneeded.
