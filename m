From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh pubkey login not working
Date: Mon, 09 Nov 2015 19:42:27 +0000
Message-ID: <10904.c155169336@nixpkgs.nixlore.dev>
In-Reply-To: <10904@nixpkgs.nixlore.dev>
References: <10904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10904#issuecomment-155169336
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that the value

```
"ssh-rsa AAAA... davidak"
```

is given in one line in your configuration.nix?
