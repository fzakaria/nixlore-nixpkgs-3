From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use "pipefail" in setup.sh
Date: Fri, 10 Oct 2014 10:36:24 +0000
Message-ID: <4453.c58639019@nixpkgs.nixlore.dev>
In-Reply-To: <4453@nixpkgs.nixlore.dev>
References: <4453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4453#issuecomment-58639019
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've forgotten that this would propagate to all builder scripts. Nevertheless, we might consider this -- in my opinion, "pipefail" brings in more explicit error checking where it needs be and less bugs. This might be a big change, though.
