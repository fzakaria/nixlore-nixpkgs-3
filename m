From: "ghasshee" <ghasshee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sagemath8.6 inotebook cannot load jmol
Date: Wed, 19 Jun 2019 07:21:10 +0000
Message-ID: <62736.c503439893@nixpkgs.nixlore.dev>
In-Reply-To: <62736@nixpkgs.nixlore.dev>
References: <62736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62736#issuecomment-503439893
X-GitHub-Login: ghasshee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It showed only the cubical skelton of 3-dimensional space and its parameters, but did not show the graph, 
with this code; 

```
sage: parametric_plot3d([cos(x),sin(x),x/10], (x,0,4*pi), color='red', viewer='threejs')
```

Does it mean that it has worked correctly as a test?
