From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leksah: add the appropriate deps (don't merge)
Date: Mon, 12 Oct 2015 14:18:41 +0000
Message-ID: <10351.c147411158@nixpkgs.nixlore.dev>
In-Reply-To: <10351@nixpkgs.nixlore.dev>
References: <10351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10351#issuecomment-147411158
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That code must not be in `wrapGAppsHook`, and we have to understand why the hook is being called twice despite `$outputs` is just one. cc @vcunat
