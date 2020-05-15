From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Fri, 15 May 2020 01:18:37 +0000
Message-ID: <87853.c628969084@nixpkgs.nixlore.dev>
In-Reply-To: <87853@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#issuecomment-628969084
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the build is a good idea. We used to use TravisCI to do some builds, but almost every PR had failed bulids because it was too slow and nixpkgs builds were too big. Maybe instead ofborg could build the manual by default?
