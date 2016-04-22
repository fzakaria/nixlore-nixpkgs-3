From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facetimehd: Only unload module if it is loaded
Date: Fri, 22 Apr 2016 03:08:36 +0000
Message-ID: <14883.c213224420@nixpkgs.nixlore.dev>
In-Reply-To: <14883@nixpkgs.nixlore.dev>
References: <14883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14883#issuecomment-213224420
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! Sure enough, tested locally to verify. I'll remove the pre-check. Do you want me to also add the `|| true` or are you okay going without?
