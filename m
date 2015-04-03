From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing 'nodejs' installs '7f' library instead
Date: Fri, 03 Apr 2015 10:58:22 +0000
Message-ID: <7091.c89253291@nixpkgs.nixlore.dev>
In-Reply-To: <7091@nixpkgs.nixlore.dev>
References: <7091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7091#issuecomment-89253291
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, I think we can safely remove the `7f` package, it's not used by any other package.
