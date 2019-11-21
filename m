From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix static building for ocaml-ng
Date: Thu, 21 Nov 2019 09:05:04 +0000
Message-ID: <73820.c556987453@nixpkgs.nixlore.dev>
In-Reply-To: <73820@nixpkgs.nixlore.dev>
References: <73820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73820#issuecomment-556987453
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl Because it doesn't appear to be working otherwise :)

My guess is that it needs to find both host and target libraries, thus requiring both host and target findlib.
