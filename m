From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds antimony 0.8.0b CAD program
Date: Tue, 02 Jun 2015 09:11:43 +0000
Message-ID: <8094.c107878303@nixpkgs.nixlore.dev>
In-Reply-To: <8094@nixpkgs.nixlore.dev>
References: <8094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8094#issuecomment-107878303
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There will be that, but such breakage has a higher chance of being noticed than somebody going through the packages and finding out which ones can be upgraded.
As I hinted above, I think the risk is manageable, because I definitely trust `python`'s no-breakage policy and I think `qt` is also pretty conservative, though I have less experience with it.
Ultimately your decision, or of the committing maintainer, I'm fine either way.
