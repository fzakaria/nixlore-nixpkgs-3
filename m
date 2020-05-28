From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr: 2.4.1 -> 2.5.2
Date: Thu, 28 May 2020 03:13:56 +0000
Message-ID: <88200.r419748805@nixpkgs.nixlore.dev>
In-Reply-To: <88200@nixpkgs.nixlore.dev>
References: <88200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88200#pullrequestreview-419748805
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there has been an regression in pkg-config files: https://github.com/AcademySoftwareFoundation/openexr/commit/0b26a9dedda4924841323677f1ce0bce37bfbeb4

We will need to fix them like here: https://github.com/fmtlib/fmt/pull/1657
