From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Improve antiquotations in multiline strings.
Date: Sun, 14 Aug 2016 13:55:58 +0000
Message-ID: <16598.c239674881@nixpkgs.nixlore.dev>
In-Reply-To: <16598@nixpkgs.nixlore.dev>
References: <16598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16598#issuecomment-239674881
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would probably not recommend a mechanism for changing the behaviour based on its evaluation, as LaTeX and Ruby proved that to be one big design mistake. (except that some user my fall in love with mono-threaded execution)

I think I suggested some hard coded tag at the top of the file, or some top-level file at the top of the directory, which define the version of the parser we should use for the anti-quotation.

I also recommended this tag as a mean to avoid bumping the minimum version, thus having is as part of a comment.
