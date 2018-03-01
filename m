From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] stubby: init at 0.2.1
Date: Thu, 01 Mar 2018 02:06:17 +0000
Message-ID: <34975.c369449966@nixpkgs.nixlore.dev>
In-Reply-To: <34975@nixpkgs.nixlore.dev>
References: <34975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34975#issuecomment-369449966
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```I took a look at the pull request, and I noticed this right above the merge commit:

leenaars force-pushed the leenaars:stubby branch from 282b2b5 to 6ec8fe0 13 days ago

I think this might have triggered an automatic merging of the pull request, which is how people merge pull requests using the command line.

The logic to automatically merge a Pull Request looks at the commit SHA's present on the Pull Request.

If all of the commit SHA's have been pushed to the base branch already, we'll automatically mark it as merged.

Would it be the case that commits that are already present in the base branch NixOS:master were force pushed to the head branch leenaars:stubby, therefore producing what we see now?```
