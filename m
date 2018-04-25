From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: Use API archive download endpoint.
Date: Wed, 25 Apr 2018 05:55:02 +0000
Message-ID: <39467.c384168917@nixpkgs.nixlore.dev>
In-Reply-To: <39467@nixpkgs.nixlore.dev>
References: <39467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39467#issuecomment-384168917
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes and no. It is necessary to write it as %2F for gitlab.com's api. The difference is, written as %2F it doesn't count as path separator of the URL but as a character of the path component.
