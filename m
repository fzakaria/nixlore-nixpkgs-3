From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idea-ultimate: idea fails to start when hidpi mode is enabled
Date: Sun, 10 Jan 2016 15:46:48 +0000
Message-ID: <12228.c170361051@nixpkgs.nixlore.dev>
In-Reply-To: <12228@nixpkgs.nixlore.dev>
References: <12228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12228#issuecomment-170361051
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes of course; Since jetbrains wontfix you have to override jdk with oraclejdk in your packageOverrides. I should add an assert for that.
