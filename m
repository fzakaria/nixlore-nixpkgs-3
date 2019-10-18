From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab backups fail
Date: Fri, 18 Oct 2019 05:51:58 +0000
Message-ID: <71124.c543524147@nixpkgs.nixlore.dev>
In-Reply-To: <71124@nixpkgs.nixlore.dev>
References: <71124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71124#issuecomment-543524147
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aah, I didn't notice the `D` in the tmpfiles rule when adding the `preStart` clean-up. That should definitely be fixed. I'll do that right away. Great detective work, @petabyteboy and @flokli!
