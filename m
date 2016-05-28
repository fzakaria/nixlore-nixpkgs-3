From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox couldn't start after update from 3.12.6 -> 3.20.1
Date: Sat, 28 May 2016 12:23:03 +0000
Message-ID: <15703.c222305891@nixpkgs.nixlore.dev>
In-Reply-To: <15703@nixpkgs.nixlore.dev>
References: <15703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15703#issuecomment-222305891
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We really need to fix the Dropbox build to use the bundled libraries whenever possible. (That will also resolve this issue permanently.) Dropbox ships libraries that have been incompatibly patched from the open source versions (and they won't say which libraries are patched).
