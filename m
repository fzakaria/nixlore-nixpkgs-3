From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vagrant error when adding images since 1.8.4
Date: Tue, 02 Aug 2016 06:57:03 +0000
Message-ID: <17300.c236817613@nixpkgs.nixlore.dev>
In-Reply-To: <17300@nixpkgs.nixlore.dev>
References: <17300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17300#issuecomment-236817613
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick precision, I use the version 1.8.1 via an old commit of the Nixpkgs repository, so it comes with old libarchive also. So maybe it could be worth exploring mixing those old libarchive and new vagrant to see what trigger the bug. Saddly I do not have much time currently for testing this.
