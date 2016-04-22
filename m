From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modprobe no longer loads facetimehd on resume
Date: Fri, 22 Apr 2016 07:31:34 +0000
Message-ID: <14885.c213302024@nixpkgs.nixlore.dev>
In-Reply-To: <14885@nixpkgs.nixlore.dev>
References: <14885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14885#issuecomment-213302024
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is broken since 48f51f118506 since the module is using `module-init-tools` which is obsolete and can't handle compressed modules.
