From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.gnupg.agent.enable = true generates warnings when .gnupg does not exist
Date: Thu, 11 Jun 2020 08:18:08 +0000
Message-ID: <29331.c642490309@nixpkgs.nixlore.dev>
In-Reply-To: <29331@nixpkgs.nixlore.dev>
References: <29331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29331#issuecomment-642490309
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant in 20.03:
```
userp@nixos > LC_ALL=C sudo su
gpg-connect-agent: failed to create temporary file '/root/.gnupg/.#lk0x0000000000d71c60.tiger.23827': No such file or directory
gpg-connect-agent: can't connect to the agent: No such file or directory
gpg-connect-agent: error sending standard options: No agent running

```
