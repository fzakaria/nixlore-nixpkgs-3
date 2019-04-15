From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot depend on pytorch + CUDA in sandboxed build
Date: Mon, 15 Apr 2019 19:22:16 +0000
Message-ID: <51671.c483383793@nixpkgs.nixlore.dev>
In-Reply-To: <51671@nixpkgs.nixlore.dev>
References: <51671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51671#issuecomment-483383793
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does 

```
echo $LD_LIBRARY_PATH                                                                                                                                                                     
```

say on your machine? For someone who has it working:

```
echo $LD_LIBRARY_PATH                                                                                                                                                                     
/run/opengl-driver/lib:/run/opengl-driver-32/lib
```
