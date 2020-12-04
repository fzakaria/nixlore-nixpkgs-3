From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to cgroupsv2
Date: Fri, 04 Dec 2020 11:32:24 +0000
Message-ID: <73800.c738734623@nixpkgs.nixlore.dev>
In-Reply-To: <73800@nixpkgs.nixlore.dev>
References: <73800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73800#issuecomment-738734623
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should probably just remove the option completely. It's apparently subtly broken on v1 as well, it just became more obvious with the migration to v2. I'll make a PR removing it?
