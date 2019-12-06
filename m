From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nano 4.6 fails to build on macOS
Date: Fri, 06 Dec 2019 16:12:54 +0000
Message-ID: <74840.c562636226@nixpkgs.nixlore.dev>
In-Reply-To: <74840@nixpkgs.nixlore.dev>
References: <74840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74840#issuecomment-562636226
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this commit fixes it:

https://git.savannah.gnu.org/cgit/nano.git/commit/?id=f516cddce749c3bf938271ef3182b9169ac8cbcc
