From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] teamviewer: 13.1.3026 -> 14.1.3399
Date: Fri, 18 Jan 2019 11:20:28 +0000
Message-ID: <54259.c455513830@nixpkgs.nixlore.dev>
In-Reply-To: <54259@nixpkgs.nixlore.dev>
References: <54259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54259#issuecomment-455513830
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a report that it might segfaults with the latest qt.
 https://github.com/NixOS/nixpkgs/pull/53117

Using `libsForQt56` should be a safer choice.
