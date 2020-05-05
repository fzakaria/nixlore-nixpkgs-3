From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opencv: rename and default to opencv4
Date: Tue, 05 May 2020 15:13:58 +0000
Message-ID: <86808.c624115843@nixpkgs.nixlore.dev>
In-Reply-To: <86808@nixpkgs.nixlore.dev>
References: <86808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86808#issuecomment-624115843
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I made `opencv4` the default `opencv` and thoroughly tested all of the affected packages with ofborg's help. Some of the affected packages were marked as broken already, and some of them do compile only with opencv2, hence the other commits.

All of the checks are available here: https://github.com/NixOS/nixpkgs/pull/86808/checks
