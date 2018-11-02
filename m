From: "ilikeavocadoes" <ilikeavocadoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyditz: init at 0.10.3
Date: Fri, 02 Nov 2018 09:07:47 +0000
Message-ID: <49637.c435315465@nixpkgs.nixlore.dev>
In-Reply-To: <49637@nixpkgs.nixlore.dev>
References: <49637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49637#issuecomment-435315465
X-GitHub-Login: ilikeavocadoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure what to do to the fact that pyditz depends on cerberus<1.2 and the version in nixpkgs is 1.2. I added a package pythonPackages.cerberus11 to address this issue, but I'm not sure what would be the correct way.
