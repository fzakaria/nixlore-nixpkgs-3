From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdfview: hardcode qmake files
Date: Thu, 24 Oct 2019 05:18:20 +0000
Message-ID: <71887.c545748457@nixpkgs.nixlore.dev>
In-Reply-To: <71887@nixpkgs.nixlore.dev>
References: <71887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71887#issuecomment-545748457
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `qmakeFlags` is an array at the `preConfigure` time? I haven't looked at the details, but this is my first association.
