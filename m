From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] updates youtube-dl
Date: Mon, 12 Mar 2018 08:07:29 +0000
Message-ID: <36843.c372223381@nixpkgs.nixlore.dev>
In-Reply-To: <36843@nixpkgs.nixlore.dev>
References: <36843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36843#issuecomment-372223381
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general please use the `package: versionX -> versionY` commit format, and rebase the commit on top of master as needed instead of merging master in the branch. I also don't understand where the empty line after the hash comes from in this merge, but this is probably related to some details of how git handled the merge.

Applied to `master`, thanks.
