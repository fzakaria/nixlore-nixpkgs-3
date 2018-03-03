From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] a single version attribute for expressions previously using "majorVersion"
Date: Sat, 03 Mar 2018 16:30:06 +0000
Message-ID: <36168.c370160544@nixpkgs.nixlore.dev>
In-Reply-To: <36168@nixpkgs.nixlore.dev>
References: <36168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36168#issuecomment-370160544
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`versionBranch` isn't really immediately obvious to me either. If I try to think about it, it seems like it refers to when a project makes a stable branching that they maintain in parallel with their unstable development branch. I prefer `majorMinor` to that because it feels more general and directly related to manipulating the version string.
