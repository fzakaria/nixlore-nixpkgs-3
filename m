From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arduino: 1.6.9 -> 1.6.12
Date: Fri, 07 Oct 2016 09:28:04 +0000
Message-ID: <19211.c252194063@nixpkgs.nixlore.dev>
In-Reply-To: <19211@nixpkgs.nixlore.dev>
References: <19211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19211#issuecomment-252194063
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cko, you removed not only 3 index files, but every other external file download needed by build process. So somehow you are not using sandboxed build, assuming that it builds at your machine.
