From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] a single version attribute for expressions previously using "majorVersion"
Date: Sat, 03 Mar 2018 14:44:12 +0000
Message-ID: <36168.c370152458@nixpkgs.nixlore.dev>
In-Reply-To: <36168@nixpkgs.nixlore.dev>
References: <36168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36168#issuecomment-370152458
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I don't really have a preference between those two. If I made it flat, I'd be doing something like:

`versionParts`
`majorVersion`
`minorVersion`
`patchVersion`
`majorMinorVersion`

The non-flat version is in the code.

@romildo Is it too early to use that feature in nixpkgs?
