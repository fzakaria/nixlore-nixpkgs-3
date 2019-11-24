From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac-with-xcas: fix build
Date: Sun, 24 Nov 2019 23:53:52 +0000
Message-ID: <74068.c557942656@nixpkgs.nixlore.dev>
In-Reply-To: <74068@nixpkgs.nixlore.dev>
References: <74068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74068#issuecomment-557942656
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin failure seems to be with clang, going to disable darwin as it's likely an upstream issue.
