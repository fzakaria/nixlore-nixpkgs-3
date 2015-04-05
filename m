From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: refactor, ffmpeg -> ffmpeg-full & add ffmpeg (minimal)
Date: Sun, 05 Apr 2015 20:25:19 +0000
Message-ID: <7160.c89846936@nixpkgs.nixlore.dev>
In-Reply-To: <7160@nixpkgs.nixlore.dev>
References: <7160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7160#issuecomment-89846936
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, trying to build `ffmpeg_0_5` with these changes, during the configure phase, I get:

```
Unknown C compiler clang
clang is unable to create an executable file.
```
