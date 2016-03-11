From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goPackages: make it easier to automate updates
Date: Fri, 11 Mar 2016 08:58:41 +0000
Message-ID: <13819.c195264725@nixpkgs.nixlore.dev>
In-Reply-To: <13819@nixpkgs.nixlore.dev>
References: <13819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13819#issuecomment-195264725
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this will only work for github repos? What we should do with projects hosted on bitbucket and others then?
How can we handle projects that specifies revisions of its dependecies with tools like godep or glide (eg. [vault](https://github.com/hashicorp/vault/tree/master/Godeps))?
