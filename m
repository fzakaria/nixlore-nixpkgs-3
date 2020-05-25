From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Mon, 25 May 2020 12:10:47 +0000
Message-ID: <76542.c633541426@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-633541426
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I propose rebasing against master, and directing the PR there.

done

> We also need to update the release notes to include the hostname restrictions from fc7a9b8.

done
I also fixed a minor mistake in the old regex pattern (did allow hostnames starting with a digit).
The old pattern seemed to be from e.g. [here](https://stackoverflow.com/a/9781662) my pattern is now based on the linked RFC and hopefully a bit easier to understand/verify.
