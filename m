From: "danielshahaf" <danielshahaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh: apply upstream fix from 5.6.1
Date: Mon, 10 Sep 2018 13:13:53 +0000
Message-ID: <46452.c419907306@nixpkgs.nixlore.dev>
In-Reply-To: <46452@nixpkgs.nixlore.dev>
References: <46452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46452#issuecomment-419907306
X-GitHub-Login: danielshahaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 5.6.1 is tagged on GitHub but not available
> on sf.net for whatever reason.

Actually, it _is_ available on sf.net on the `zsh-dev` directory. This is because 5.6.1 is currently in testing on the upstream development mailing list; if no blockers are found, it will be uploaded to the usual directory and announced to zsh-announce@.

In principle, I wouldn't expect downstreams to package versions that haven't been announced outside the development list.  At least, that's what I'm used to; see https://github.com/apache/subversion/blob/bed1c4dbbd6ce7fe9bbddd5245c50202832478da/tools/dist/templates/rc-release-ann.ezt#L40-L51
