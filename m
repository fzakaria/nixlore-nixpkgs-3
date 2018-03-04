From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specify Version of Package in Build Inputs
Date: Sun, 04 Mar 2018 09:18:06 +0000
Message-ID: <36266.c370213952@nixpkgs.nixlore.dev>
In-Reply-To: <36266@nixpkgs.nixlore.dev>
References: <36266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36266#issuecomment-370213952
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Am I correct in saying that for nix channel 17.09, from its first release date on, is totally immutable?  That the versions are fixed at the time of publication?

No; say, Firefox updates will get backported for sure. In general, if an upgrade fixes a major data consistency bug or a vulnerability, and upstream says that it is most likely backwards compatible, the new version will replace the old one in stable.
