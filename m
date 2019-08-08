From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildOcaml: remove camlp4 dependency
Date: Thu, 08 Aug 2019 20:58:11 +0000
Message-ID: <65632.c519684978@nixpkgs.nixlore.dev>
In-Reply-To: <65632@nixpkgs.nixlore.dev>
References: <65632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65632#issuecomment-519684978
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added 4.08 support to campl4 here #66343.
But I think this is still worthwhile to remove campl4, the project mentioned that this will be the last release, so it won't be available >4.08 anyway
