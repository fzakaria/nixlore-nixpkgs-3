From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SourceCode Pro with incorrect SHA256
Date: Wed, 13 Jan 2016 23:41:31 +0000
Message-ID: <12372.c171473149@nixpkgs.nixlore.dev>
In-Reply-To: <12372@nixpkgs.nixlore.dev>
References: <12372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12372#issuecomment-171473149
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because someone used `fetchurl` to get a dynamically generated tarball from GitHub. There's `fetchFromGitHub` just for that reason...
