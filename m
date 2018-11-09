From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.nibabel: 2.3.0 -> 2.3.1
Date: Fri, 09 Nov 2018 23:22:13 +0000
Message-ID: <49976.c437526397@nixpkgs.nixlore.dev>
In-Reply-To: <49976@nixpkgs.nixlore.dev>
References: <49976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49976#issuecomment-437526397
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ashgillman I think the only way is to skip all the tests with `doCheck = false;`
