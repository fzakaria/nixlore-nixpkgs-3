From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove null fields
Date: Mon, 05 Mar 2018 16:17:56 +0000
Message-ID: <36347.c370473199@nixpkgs.nixlore.dev>
In-Reply-To: <36347@nixpkgs.nixlore.dev>
References: <36347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36347#issuecomment-370473199
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A follow-up fix to this should probably assert the structure of each maintainer is correct, with a minimum of name / github / email set to strings.
