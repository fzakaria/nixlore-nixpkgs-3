From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon-terminal: fixes "Using the 'memory' GSettings backend" issue
Date: Mon, 26 Mar 2018 22:39:50 +0000
Message-ID: <37896.c376334798@nixpkgs.nixlore.dev>
In-Reply-To: <37896@nixpkgs.nixlore.dev>
References: <37896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37896#issuecomment-376334798
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the `preConfigure` attribute is not necessary, it points to a wrong path anyway.
