From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.openssh.permitRootLogin = "no" does nothing
Date: Fri, 09 Oct 2015 17:28:28 +0000
Message-ID: <10294.c146939509@nixpkgs.nixlore.dev>
In-Reply-To: <10294@nixpkgs.nixlore.dev>
References: <10294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10294#issuecomment-146939509
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It contains

```
PermitRootLogin no
```

as expected, but this setting does not appear to be effective. I can still see in my log that bruteforce attackers are getting as far as PAM in the authentication process, which should be impossible. This is no real problem for me; I have password authentication disabled and no authorized keys for root, but still!
