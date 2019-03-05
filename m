From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix cairocffi build
Date: Tue, 05 Mar 2019 09:09:07 +0000
Message-ID: <56839.c469599811@nixpkgs.nixlore.dev>
In-Reply-To: <56839@nixpkgs.nixlore.dev>
References: <56839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56839#issuecomment-469599811
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Mar 05, 2019 at 12:29:50AM -0800, Frederik Rietdijk wrote:
> @GrahamcOfBorg python2.pkgs.cairocffi python3.pkgs.cairocffi
> 

FYI cairocffi is 3.5+ library now.
Probably I should add assert as well.
