From: "andrew-field" <andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill-log: init at 10.1.0
Date: Fri, 18 Dec 2026 20:28:26 +0000
Message-ID: <602827.c7852464724@nixpkgs.nixlore.dev>
In-Reply-To: <602827@nixpkgs.nixlore.dev>
References: <602827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602827#issuecomment-7852464724
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Super! That substitution works well. Now I can patch the quill-log changes when building the iw4x-launcher on the nix side (and remove it all together when the change has been merged upstream), this is no longer needed. I'll close this.

@r-burns @odygrd Thanks for your help!
