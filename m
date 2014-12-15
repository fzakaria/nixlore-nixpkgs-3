From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build master on NixOS
Date: Mon, 15 Dec 2014 01:31:24 +0000
Message-ID: <5335.c66940005@nixpkgs.nixlore.dev>
In-Reply-To: <5335@nixpkgs.nixlore.dev>
References: <5335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5335#issuecomment-66940005
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far:

```
* Hostname was NOT found in DNS cache
* getaddrinfo(3) failed for ftpmirror.gnu.org:80
* Couldn't resolve host 'ftpmirror.gnu.org'
* Closing connection 0
```

/etc/resolv.conf exists.
