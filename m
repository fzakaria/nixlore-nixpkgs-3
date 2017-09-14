From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org is down
Date: Thu, 14 Sep 2017 20:10:37 +0000
Message-ID: <29389.c329595067@nixpkgs.nixlore.dev>
In-Reply-To: <29389@nixpkgs.nixlore.dev>
References: <29389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29389#issuecomment-329595067
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having a [lot of trouble](https://github.com/NixOS/nixpkgs/issues/29391) (I'm actually in the eastern US, assuming that matters):

```
$ dig cache.nixos.org +short
d3m36hgdyp4koz.cloudfront.net.
54.230.161.241
54.230.161.105
54.230.161.41
54.230.161.32
54.230.161.242
54.230.161.57
54.230.161.157
54.230.161.76

$ dig cache.nixos.org +short AAAA
d3m36hgdyp4koz.cloudfront.net.
2600:9000:2019:a800:10:dfa4:b0c0:93a1
2600:9000:2019:cc00:10:dfa4:b0c0:93a1
2600:9000:2019:4800:10:dfa4:b0c0:93a1
2600:9000:2019:ee00:10:dfa4:b0c0:93a1
2600:9000:2019:b400:10:dfa4:b0c0:93a1
2600:9000:2019:0:10:dfa4:b0c0:93a1
2600:9000:2019:4c00:10:dfa4:b0c0:93a1
2600:9000:2019:a00:10:dfa4:b0c0:93a1
```
