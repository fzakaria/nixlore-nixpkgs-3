From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update HDF5 and add option to compile Fortran2003 interface
Date: Sat, 18 Nov 2017 18:49:44 +0000
Message-ID: <31781.c345462554@nixpkgs.nixlore.dev>
In-Reply-To: <31781@nixpkgs.nixlore.dev>
References: <31781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31781#issuecomment-345462554
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The doc states that:

```
Due to the requirements of some of the new features, the format of a 1.10.x HDF5 file is likely to be different from that of a 1.8.x HDF5 file. This means that tools and applications built to read 1.10.x files will be able to read a 1.8.x file, but tools built to read 1.8.x files may not be able to read a 1.10.x file. 
```

I am fine with updating to 1.10 branch as default, but I think it would be preferable to keep the 1.8 branch around since it is still widely used (and default in many distributions).
