From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc is broken on armv7l-linux
Date: Tue, 09 Jan 2018 09:48:20 +0000
Message-ID: <33403.c356233715@nixpkgs.nixlore.dev>
In-Reply-To: <33403@nixpkgs.nixlore.dev>
References: <33403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33403#issuecomment-356233715
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Until you have a chance to fix this, I would like to revert 0f5c80463176f7b146e8ef1943a3bbd61d4cbaf0. As far as I can tell, it will have no impact on any other scenario other than native `armv7l-linux` builds.
