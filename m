From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Mon, 31 Jul 2017 09:11:17 +0000
Message-ID: <27105.c319011936@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-319011936
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra In a sense, it will not "suddenly" listen on 127.0.0.1 as `networking.fqdn` did not exist prior to this PR. But you point that it can lead to misunderstandings and cause a mess seems clear to me. Then should `networking.fqdn` be removed entirely? Or should something like `fqdnIP` added?
