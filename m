From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono46: mark as insecure (CVE-2018-1002208)
Date: Mon, 29 Oct 2018 18:57:43 +0000
Message-ID: <49369.c434037033@nixpkgs.nixlore.dev>
In-Reply-To: <49369@nixpkgs.nixlore.dev>
References: <49369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49369#issuecomment-434037033
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just notifying maintainers of packages that might still rely on `mono46`
* @jraygauthier for `cpptools` and `pythonnet`
* @thoughtpolice @raskin for `fsharp41`
* @puffnfresh for `eventstore`
* @stesie for `tomboy`
