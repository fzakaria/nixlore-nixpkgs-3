From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: 0.10.6 -> 0.11
Date: Thu, 16 Jan 2020 05:46:36 +0000
Message-ID: <77483.c574993937@nixpkgs.nixlore.dev>
In-Reply-To: <77483@nixpkgs.nixlore.dev>
References: <77483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77483#issuecomment-574993937
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build complains that `.git` is missing but if you create the file it would have generated if `.git` existed the build succeeds.
