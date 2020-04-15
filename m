From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Wed, 15 Apr 2020 08:39:13 +0000
Message-ID: <84189.c613902192@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-613902192
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 : I understand the issue with evaluation size, but I don’t think it is possible to do what you ask.

If I understand correctly the node-packages-v10 content, it adds unversionned node packages. It could probably seem to work with approximately identical package version, but for big bumps (major version change) it will put an unsolvable mess into the peertube instance, won’t it?
