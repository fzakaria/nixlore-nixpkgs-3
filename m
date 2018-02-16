From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Extension Pack checksum mismatch
Date: Fri, 16 Feb 2018 12:06:46 +0000
Message-ID: <34846.c366219005@nixpkgs.nixlore.dev>
In-Reply-To: <34846@nixpkgs.nixlore.dev>
References: <34846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34846#issuecomment-366219005
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have the same problem. I tried patching in virtualboxn (and the 4.1.15 kernel) from unstable in an overlay, but now I sadly get this error:

```
Too many heap sections: Increase MAXHINCR or MAX_HEAP_SECTS
```
Is there any other way I can override this so I can rebuild my system?
