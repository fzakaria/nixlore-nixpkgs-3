From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps libvirtd fails since username can't be detected
Date: Fri, 24 Apr 2020 03:46:28 +0000
Message-ID: <71157.c618785558@nixpkgs.nixlore.dev>
In-Reply-To: <71157@nixpkgs.nixlore.dev>
References: <71157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71157#issuecomment-618785558
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eek, right,

 * https://github.com/NixOS/nixops/issues/1216#issuecomment-590116833

I noted there that it wasn't the fix for the Nixops-side issue, but didn't re-open that issue. Sorry.

Though, the issue, in Nixops, has been solved. I don't know why there has not been an update to it to use the now fixed plugin. I am not involved with the Nixops project though.

* * *

@eadwu I updated the title to better reflect the situation, since *runInLinuxVM* now doesn't fail under the same situation. Tell me if the title is wrong.
