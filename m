From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: determine whether libGL.so.1 is present
Date: Thu, 13 Oct 2016 20:16:26 +0000
Message-ID: <19518.c253626165@nixpkgs.nixlore.dev>
In-Reply-To: <19518@nixpkgs.nixlore.dev>
References: <19518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19518#issuecomment-253626165
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  hardware.opengl = {
    driSupport = true;
    driSupport32Bit = true;
  };
```
