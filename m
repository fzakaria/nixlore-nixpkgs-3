From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Thu, 17 Sep 2015 07:31:43 +0000
Message-ID: <287.c140992105@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-140992105
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'm currently missing the following:

```
       amssymb
       everyshi
       fontenc
       graphicx
       iflang
       inputenc
       remreset
       texcomp
       texnames
       tikz
```

Previously I've been using

```
    (texLiveAggregationFun { paths = [
      texLive
      texLiveExtra
      texLivePGF
    ];})
```

So, possibly those packages are from `texLiveExtra` and `texLivePGF`. Also, in an another project I'd prefer to have a more recent version of a specific package than was packaged into texLive release and was hoping it to be possible to manually override some packages with more recent versions from CTAN.
