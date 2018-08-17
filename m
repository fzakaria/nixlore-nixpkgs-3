From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: added groups kvm, render
Date: Fri, 17 Aug 2018 03:49:24 +0000
Message-ID: <45083.c413749839@nixpkgs.nixlore.dev>
In-Reply-To: <45083@nixpkgs.nixlore.dev>
References: <45083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45083#issuecomment-413749839
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the sysusers.d file is machine-parseable thus could be used in a nixos test for instance. (I mean, ideally we'd just use the file directly to avoid this kind of problems, but it probably sounds kind of hard to fit into our passwd/shadow generator).
