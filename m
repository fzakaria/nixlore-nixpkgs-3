From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (WIP) Package Gnome-Pie
Date: Mon, 05 Aug 2019 21:50:20 +0000
Message-ID: <65737.c518414249@nixpkgs.nixlore.dev>
In-Reply-To: <65737@nixpkgs.nixlore.dev>
References: <65737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65737#issuecomment-518414249
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libpcre warning is glib/cmake issue, see https://github.com/NixOS/nixpkgs/pull/15046
The CMake warnings are again unrelated, see https://github.com/NixOS/nixpkgs/pull/52859#issuecomment-449875911 for a possible solution.
