From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update vscode
Date: Sat, 04 Mar 2017 11:46:32 +0000
Message-ID: <23410.c284146537@nixpkgs.nixlore.dev>
In-Reply-To: <23410@nixpkgs.nixlore.dev>
References: <23410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23410#issuecomment-284146537
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source is MIT licensed but the pre-built binary from Microsoft that we are using falls under the "MICROSOFT SOFTWARE LICENSE TERMS". It specifically states that "You may not [..] share, publish, or lend the software [..] to any third party", thus making it unfree.

We would have to compile it from source ourselves to create a binary we can distribute freely.
