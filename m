From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: `steamlink`
Date: Mon, 10 Feb 2020 21:44:44 +0000
Message-ID: <77026.c584372476@nixpkgs.nixlore.dev>
In-Reply-To: <77026@nixpkgs.nixlore.dev>
References: <77026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77026#issuecomment-584372476
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to package Steam Link at the moment.
Steam Link is dependent on the libstdc++ library, which currently fails to build, see  #79761.
Until that is fixed I am going to try to get Steam Link to work on an older version of nixpkgs.
