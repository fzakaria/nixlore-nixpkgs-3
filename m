From: "doublec" <doublec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freenet: rewrite wrapper to not depend on PATH
Date: Tue, 05 Jan 2016 00:44:16 +0000
Message-ID: <12107.c168856106@nixpkgs.nixlore.dev>
In-Reply-To: <12107@nixpkgs.nixlore.dev>
References: <12107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12107#issuecomment-168856106
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can test but the original was working for me. I'll report back here shortly if things still work. Basic steps are run freenet:

```
$ freenet
```

Then visit http:/127.0.0.1:8888 in the browser and see if it shows the freenet installation wizard.
