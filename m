From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bringing up aarch64 target
Date: Sat, 05 Mar 2016 09:57:59 +0000
Message-ID: <13042.c192615083@nixpkgs.nixlore.dev>
In-Reply-To: <13042@nixpkgs.nixlore.dev>
References: <13042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13042#issuecomment-192615083
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased my work on Eelco's binutils-2.26 branch and now I was able to build `hello`: https://github.com/dezgeg/nixpkgs/tree/pr-bootstrap-tools-cross. Still needs a lots of cleanup from all the hacks.
