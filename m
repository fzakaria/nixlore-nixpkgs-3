From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeTextFile: support large files,
Date: Thu, 14 May 2015 06:13:03 +0000
Message-ID: <6303.c101932026@nixpkgs.nixlore.dev>
In-Reply-To: <6303@nixpkgs.nixlore.dev>
References: <6303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6303#issuecomment-101932026
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since NixOS/nixpkgs/pull/6411 isn't usable yet, I'm looking at this as a short-term workaround. However, I don't understand how a split in a hash would be a problem. Does the hash scanner parse the resulting file to determine runtime dependency?
