From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk7: replace vulnerable cups version
Date: Thu, 28 Jul 2016 01:23:09 +0000
Message-ID: <17214.c235770733@nixpkgs.nixlore.dev>
In-Reply-To: <17214@nixpkgs.nixlore.dev>
References: <17214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17214#issuecomment-235770733
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The headers are probably only needed for the build and openjdk still builds fine. I've looked at other distributions: They use their currently available version of cups. So merging this should be fine.
