From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS user sockets: install section missing
Date: Wed, 30 Mar 2016 07:15:16 +0000
Message-ID: <14195.c203284174@nixpkgs.nixlore.dev>
In-Reply-To: <14195@nixpkgs.nixlore.dev>
References: <14195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14195#issuecomment-203284174
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the reason for this behaviour is that `basic.target` is only available in the system session and not in the user session?
