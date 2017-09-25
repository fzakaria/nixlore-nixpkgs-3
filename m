From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade default gcc to 7.x
Date: Mon, 25 Sep 2017 09:07:23 +0000
Message-ID: <27794.c331821633@nixpkgs.nixlore.dev>
In-Reply-To: <27794@nixpkgs.nixlore.dev>
References: <27794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27794#issuecomment-331821633
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Fedora tests](https://lists.fedoraproject.org/archives/list/devel@lists.fedoraproject.org/thread/7OS7EDKLZDY27C6777O6HE2QMF7YU3X7/) didn't show a mass failure, so it might be easier than the step to 6.x.  I can see a potential catch: some C++ operators change ABI between 6.x and 7.x, so the usual trick of switching some individual packages to older gcc might not always work anymore.
