From: "stephengroat" <stephengroat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform-providers: update and improve update script
Date: Wed, 06 Nov 2019 21:59:22 +0000
Message-ID: <72939.c550519693@nixpkgs.nixlore.dev>
In-Reply-To: <72939@nixpkgs.nixlore.dev>
References: <72939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72939#issuecomment-550519693
X-GitHub-Login: stephengroat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

any reason not to seperate the `pass` provider out into a different directory, similar to `ansible`, etc.? i like the idea, but adding in `rev` seems to add a lot of duplication (over 100 lines) to cover a single case that's out of the norm for `terraform-providers` hosted repos, which are standard
