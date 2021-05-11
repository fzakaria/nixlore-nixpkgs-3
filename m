From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Tue, 11 May 2021 09:15:06 +0000
Message-ID: <67576.c838132061@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-838132061
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main concern is that keeping the packages in sync is much easier when rebasing than if they were in separate files. ~~Hmm, maybe we could add a lot of conditionals and keep everything in a single file.~~ Nah, looking at the diff, that would be too much of a mess too.
