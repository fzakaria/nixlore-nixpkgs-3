From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opengl:/run/opengl-driver/lib/dri directory not generated
Date: Sat, 02 Jun 2018 22:29:45 +0000
Message-ID: <41392.c394121541@nixpkgs.nixlore.dev>
In-Reply-To: <41392@nixpkgs.nixlore.dev>
References: <41392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41392#issuecomment-394121541
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ls -lL /run/opengl-driver/lib/dri
ls: cannot access '/run/opengl-driver/lib/dri': No such file or directory
```

Also this seem like a path that should be corrected during the build
