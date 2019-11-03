From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: install providers and add update script
Date: Sun, 03 Nov 2019 05:11:07 +0000
Message-ID: <72373.r310799782@nixpkgs.nixlore.dev>
In-Reply-To: <72373@nixpkgs.nixlore.dev>
References: <72373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72373#pullrequestreview-310799782
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I would rename "fetch-pulumi.sh" to something else like "update.sh" or "maintain.sh" because otherwise the name sounds as if you are implementing a custom fetcher, which you did not.
Also would be nice to run the ShellCheck on it.

Otherwise LGTM.

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
