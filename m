From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: Update from 1.7.14 -> 1.8.5
Date: Mon, 30 Dec 2013 16:28:14 +0000
Message-ID: <1427.c31353738@nixpkgs.nixlore.dev>
In-Reply-To: <1427@nixpkgs.nixlore.dev>
References: <1427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1427#issuecomment-31353738
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Subversion 1.8.x release notes say:

```
    * require serf as client-side http library (neon support removed) (r1349694)
```

So shouldn't this commit add a dependency on serf and drop the dependency on neon?
