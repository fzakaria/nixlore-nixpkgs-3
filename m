From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] master -> staging-next
Date: Sun, 16 Feb 2020 07:56:28 +0000
Message-ID: <80249.c586679060@nixpkgs.nixlore.dev>
In-Reply-To: <80249@nixpkgs.nixlore.dev>
References: <80249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80249#issuecomment-586679060
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure?  I changed the target branch from `staging` to `staging-next`, but if that's actually how it's supposed to be done, then I think the [RFC wording](https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md) might be out of date?  

> staging-next is branched from staging and only fixes to stabilize and security fixes shall be delivered to this branch. This branch shall be merged into master when deemed of sufficiently high quality.

This seems to imply that the merge goes `master -> staging -> staging-next -> master`.
