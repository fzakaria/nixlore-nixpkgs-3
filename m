From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox seems to have a runtime dependency on "which"
Date: Fri, 04 Apr 2014 01:41:26 +0000
Message-ID: <267.c39524399@nixpkgs.nixlore.dev>
In-Reply-To: <267@nixpkgs.nixlore.dev>
References: <267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267#issuecomment-39524399
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anyone working on this? IMO most use cases of `which` in runtime binaries should instead be replaced with hard-coded paths...
