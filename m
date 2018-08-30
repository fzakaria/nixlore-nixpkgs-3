From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: split utilities to a bin output
Date: Thu, 30 Aug 2018 20:23:42 +0000
Message-ID: <42193.c417455058@nixpkgs.nixlore.dev>
In-Reply-To: <42193@nixpkgs.nixlore.dev>
References: <42193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42193#issuecomment-417455058
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anything that wants the libraries probably is actually using the `dev` output for headers too, so it should be OK?
