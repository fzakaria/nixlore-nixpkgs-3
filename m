From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qimgv: enable video support
Date: Sat, 11 Apr 2020 22:33:47 +0000
Message-ID: <84965.c612526880@nixpkgs.nixlore.dev>
In-Reply-To: <84965@nixpkgs.nixlore.dev>
References: <84965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84965#issuecomment-612526880
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to play a mp4 but it ...just never did:

```
Caught Exiv2 exception '/home/grahamc/Downloads/generator-web-starter.mp4: The file contains data of an unknown image type'
```

but

```
[grahamc@Petunia:~]$ file /home/grahamc/Downloads/generator-web-starter.mp4
/home/grahamc/Downloads/generator-web-starter.mp4: ISO Media, MP4 v2 [ISO 14496-14]

```
