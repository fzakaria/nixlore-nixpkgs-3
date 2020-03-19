From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvipng extremely slow
Date: Thu, 19 Mar 2020 08:22:50 +0000
Message-ID: <82923.c601048326@nixpkgs.nixlore.dev>
In-Reply-To: <82923@nixpkgs.nixlore.dev>
References: <82923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82923#issuecomment-601048326
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jethrokuan
Maybe you could run dvipng under "strace -rf" to see if any specific filesystem activity eats up the time?
