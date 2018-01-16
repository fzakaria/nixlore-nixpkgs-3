From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxel: init at 0.7.2
Date: Tue, 16 Jan 2018 07:36:32 +0000
Message-ID: <33882.c357876566@nixpkgs.nixlore.dev>
In-Reply-To: <33882@nixpkgs.nixlore.dev>
References: <33882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33882#issuecomment-357876566
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tilpner Sorry, that's my bad. 
The `LD_PRELOAD_PATH` is set but I don't know why it is set!
```
echo $LD_LIBRARY_PATH 
/run/opengl-driver/lib:/run/opengl-driver-32/lib
```

Anyway, it works for me. 
LGTM.
