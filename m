From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3b misses cdrkit dependency
Date: Wed, 28 Jan 2015 19:45:38 +0000
Message-ID: <6002.c71901923@nixpkgs.nixlore.dev>
In-Reply-To: <6002@nixpkgs.nixlore.dev>
References: <6002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6002#issuecomment-71901923
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case, I'll wrap `k3b` to suffix the path with `cdrecord`. If the user has the setuid version installed, that will be used instead.
