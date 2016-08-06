From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audit still outputs messages after being disabled
Date: Sat, 06 Aug 2016 22:25:12 +0000
Message-ID: <16590.c238052210@nixpkgs.nixlore.dev>
In-Reply-To: <16590@nixpkgs.nixlore.dev>
References: <16590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16590#issuecomment-238052210
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until this is fixed the following lines will completely disable auditing:

```
security.audit.enable = false;
boot.kernelParams = [ "audit=0" ];
```
