From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher: 3.0.11 -> 3.0.17
Date: Fri, 06 Dec 2019 16:41:14 +0000
Message-ID: <75090.c562646819@nixpkgs.nixlore.dev>
In-Reply-To: <75090@nixpkgs.nixlore.dev>
References: <75090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75090#issuecomment-562646819
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did, the issue is that they have a local file called regex.h which is colliding with the std regex.h
