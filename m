From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Updated OpenSSL to v1.0.2a
Date: Thu, 28 May 2015 22:04:39 +0000
Message-ID: <8050.c106613476@nixpkgs.nixlore.dev>
In-Reply-To: <8050@nixpkgs.nixlore.dev>
References: <8050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8050#issuecomment-106613476
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's add it as a separate attribute (no rebuilds needed), and we can just switch the default after branching off the release. Packages that require it would use it immediately.
