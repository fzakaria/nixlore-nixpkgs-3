From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Mon, 04 May 2020 21:57:39 +0000
Message-ID: <85169.c623729751@nixpkgs.nixlore.dev>
In-Reply-To: <85169@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#issuecomment-623729751
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reworked the PR from 1.0RC1 to 1.0 final, but I am unable to build locally because of the following error:

```
trying https://media.inkscape.org/dl/resources/file/inkscape-1.0.tar.xz
curl: (22) The requested URL returned error: 503
Warning: Transient problem: HTTP error Will retry in 1 seconds. 3 retries
```

Maybe the Inkscape servers are overloaded, or there is another problem.

I will try again tomorrow. I'll keep the PR in the draft state for now.
