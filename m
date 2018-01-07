From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tigervnc doesn't build on unstable
Date: Sun, 07 Jan 2018 14:45:41 +0000
Message-ID: <33463.c355827456@nixpkgs.nixlore.dev>
In-Reply-To: <33463@nixpkgs.nixlore.dev>
References: <33463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33463#issuecomment-355827456
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. They don't disable it either, not sure.  I suspect it is enabled by default when asking for glx since it's apparently required.  They do include 'compositeproto' as a build dep, not sure if we do as well.
