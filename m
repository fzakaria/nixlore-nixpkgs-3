From: "jamesthompson" <jamesthompson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: init at v1.8.1
Date: Mon, 16 Oct 2017 12:15:02 +0000
Message-ID: <30450.c336868592@nixpkgs.nixlore.dev>
In-Reply-To: <30450@nixpkgs.nixlore.dev>
References: <30450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30450#issuecomment-336868592
X-GitHub-Login: jamesthompson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin  I just wanted this tool, not the entire kubernetes install as I am simply administering a kubernetes cluster on google container engine.

This is my first nixpkgs PR. I thought seeing as there were a bunch of other basically pre-compiled tools in the nixpkgs set, that downloading this one (despite not being compressed) would also be fine. Happy to build the kubectl binary from the github-hosted source as well if that is the preferred means of building these kinds of derivations. But then, I'm not reallly au fait with the the intrinsic weirdness of golang builds.
