From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xserver.{desktopManager,windowManager}.default configuration breaks after upgrade to master
Date: Mon, 30 Dec 2019 22:03:28 +0000
Message-ID: <76684.c569809515@nixpkgs.nixlore.dev>
In-Reply-To: <76684@nixpkgs.nixlore.dev>
References: <76684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76684#issuecomment-569809515
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, release notes are included in the pull request:

https://github.com/NixOS/nixpkgs/pull/53843/files#diff-9fb30f84bbdfa273940339fa157a012e

Also the module system should give you upgrade instruction when we fix the oversight. Could you test the patch above?
