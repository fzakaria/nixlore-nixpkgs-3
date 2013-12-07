From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding IntelliJ IDEA13 Community and Ultimate
Date: Sat, 07 Dec 2013 08:26:26 +0000
Message-ID: <1336.c30050545@nixpkgs.nixlore.dev>
In-Reply-To: <1336@nixpkgs.nixlore.dev>
References: <1336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1336#issuecomment-30050545
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, fixed. Should the absolute non free license also be added to lib/licenses? like:

```
idea_personal = { 
   shortName ="IDEA Personal License";
   fullName = "IDEA Personal License";
   url ="https://www.jetbrains.com/idea/buy/personal_license.html":
}
```

Instead of just unfree? I.e. do we add non free licenses to lib/licenses in general?
