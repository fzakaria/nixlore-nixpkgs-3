From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faudio, wine, vkd3d: add faudio 19.10 and vkd3d 1.1 to wine
Date: Fri, 04 Oct 2019 13:57:42 +0000
Message-ID: <68952.c538408351@nixpkgs.nixlore.dev>
In-Reply-To: <68952@nixpkgs.nixlore.dev>
References: <68952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68952#issuecomment-538408351
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I runned the test suite for vkd3d, and both of them succeeded, however, d3dv12 fail at 8 tests (over around 270 000 tests). However, dolphin fail to run (I will try to investigate)
