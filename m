From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire: add
Date: Sun, 20 Oct 2019 02:25:39 +0000
Message-ID: <71413.c544214237@nixpkgs.nixlore.dev>
In-Reply-To: <71413@nixpkgs.nixlore.dev>
References: <71413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71413#issuecomment-544214237
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added support for darwin. @dmjio has confirmed that this works for him, with the caveat that you cant get cudatoolkit so arrayfire will offload to cpu.
