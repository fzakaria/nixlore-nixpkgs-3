From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.opentracing: init at 2.2.0
Date: Thu, 05 Sep 2019 13:14:37 +0000
Message-ID: <67760.c528357426@nixpkgs.nixlore.dev>
In-Reply-To: <67760@nixpkgs.nixlore.dev>
References: <67760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67760#issuecomment-528357426
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hi @wd15 , I have tried to update as suggested. Thanks.
>
> You could also [swap the order](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History) of the two remaining commits.

Hi @wd15, When i went to reverse the commit order, I realised that the order in my branch is already in reverse order (add maintainer first).  But may be due to date difference it is not shown properly here.
```
> git log 
commit b871d8dd24451234f5db620873d3c4a40d00c7d3 (HEAD -> opentracing_python)
Author: Rakesh4G <rakeshgupta4u@gmail.com>
Date:   Fri Aug 30 20:44:50 2019 +1000

    python3Packages.opentracing: init at 2.2.0

commit 68fa9b6defa50ea19bfc16f0141a889a93c24fb0
Author: Rakesh4G <rakeshgupta4u@gmail.com>
Date:   Mon Sep 2 16:12:16 2019 +1000

    maintainers: add rakesh4g


```
