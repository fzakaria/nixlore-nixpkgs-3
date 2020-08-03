From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Mon, 03 Aug 2020 23:43:47 +0000
Message-ID: <82743.c668293600@nixpkgs.nixlore.dev>
In-Reply-To: <82743@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#issuecomment-668293600
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now updated to term this feature freeform modules instead and revised the documentation to be less RFC-y. Also fixed a bug with freeform modules. Once the documentation is reviewed, I think this PR is ready for merging.

New section under "Writing modules" (rendered screenshot):

![Screen Shot 2020-08-04 at 01 39 38](https://user-images.githubusercontent.com/20525370/89237441-6ff02600-d5f3-11ea-94b0-4d2d3f585f10.png)

New section under the `settings` option docs (introduced in #75584) (rendered screenshot):

![Screen Shot 2020-08-04 at 01 39 56](https://user-images.githubusercontent.com/20525370/89237484-92823f00-d5f3-11ea-92c8-e87155752eca.png)
