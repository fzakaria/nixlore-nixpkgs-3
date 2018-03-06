From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python grpcio doesn't build on darwin
Date: Tue, 06 Mar 2018 12:19:26 +0000
Message-ID: <33765.c370763669@nixpkgs.nixlore.dev>
In-Reply-To: <33765@nixpkgs.nixlore.dev>
References: <33765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33765#issuecomment-370763669
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try: `preBuild = "unset AR";`
