From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bc: fix for cross
Date: Fri, 19 Jan 2018 15:52:14 +0000
Message-ID: <33478.c359005303@nixpkgs.nixlore.dev>
In-Reply-To: <33478@nixpkgs.nixlore.dev>
References: <33478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33478#issuecomment-359005303
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill last thing is the native libraries really should be `nativeBuildInputs` not `depsBuildBuild`. Weird that this works. I'm going to investigate.
