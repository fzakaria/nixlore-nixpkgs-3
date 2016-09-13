From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use GTK3 by default where applicable
Date: Tue, 13 Sep 2016 18:21:46 +0000
Message-ID: <18559.c246774989@nixpkgs.nixlore.dev>
In-Reply-To: <18559@nixpkgs.nixlore.dev>
References: <18559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18559#issuecomment-246774989
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

( **TODO** )
`libcanberra` contains  

```
passthru = {
    gtkModule = "/lib/gtk-2.0/";
  };
```

Which seems to be used only in firefox right now (09f342edc991e63d5873ca474fa8c850dcafad2a).
