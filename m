From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyloggingpp: 9.95.0 -> 9.96.0
Date: Thu, 12 Oct 2017 10:40:36 +0000
Message-ID: <30337.c336090724@nixpkgs.nixlore.dev>
In-Reply-To: <30337@nixpkgs.nixlore.dev>
References: <30337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30337#issuecomment-336090724
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I said, we prefer dynamic libraries over static libraries, I meant we base this decisions on the availability of both. Shared libraries reduced disk space, ram usage and compile time in general and we have a great package manager to take of them. Here it seems we only have either header or a static library - I would make this decision up to you.
