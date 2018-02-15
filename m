From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] syncthing: Add discovery/relay servers, improve build
Date: Thu, 15 Feb 2018 02:28:34 +0000
Message-ID: <34831.c365808954@nixpkgs.nixlore.dev>
In-Reply-To: <34831@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831#issuecomment-365808954
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg - Apologies for the wait on this one, but I just pushed a commit that splits up things into a common core, and different packages for `syncthing-relay` and `syncthing-discovery`.  Thoughts on this approach?
