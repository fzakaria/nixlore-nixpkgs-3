From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift-gtk is missing
Date: Fri, 01 May 2015 20:35:02 +0000
Message-ID: <7655.c98229140@nixpkgs.nixlore.dev>
In-Reply-To: <7655@nixpkgs.nixlore.dev>
References: <7655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7655#issuecomment-98229140
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on it but it will take some time. Version `1.9` and newer requires python 3 with gtk3, pygobject2 and appindicator3. The latter one isn't available in NixOS. I'll look into it

https://github.com/geerds/nixpkgs/commit/356270240241696726f31e47da3ee6a4cec4df02
