From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mechanize: 0.2.5 -> 0.3.5
Date: Fri, 07 Jul 2017 00:21:01 +0000
Message-ID: <27191.c313553906@nixpkgs.nixlore.dev>
In-Reply-To: <27191@nixpkgs.nixlore.dev>
References: <27191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27191#issuecomment-313553906
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's see if propagating html5lib fixes it...I thought there was a problem in calibre if I included it in propagatedBuildInputs, but re-testing seems to indicate it is a non-issue.
