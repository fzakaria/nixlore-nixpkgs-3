From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] stdenv.mkDerivation: add support for env attrset
Date: Tue, 31 Dec 2019 09:04:53 +0000
Message-ID: <76732.c569892742@nixpkgs.nixlore.dev>
In-Reply-To: <76732@nixpkgs.nixlore.dev>
References: <76732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76732#issuecomment-569892742
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it crashes on infinite recursion in stage4 of darwin bootstrapping. Any idea how to reproduce the issue locally on NixOS?

**Edit:** Never mind the ofborg [checkMeta trick](https://github.com/NixOS/ofborg#running-meta-checks-locally) works.
