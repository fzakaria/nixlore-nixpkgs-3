From: "ssl19" <ssl19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable starts XQuartz on startup on darwin
Date: Thu, 06 Apr 2023 14:05:39 +0000
Message-ID: <45883.c1499119634@nixpkgs.nixlore.dev>
In-Reply-To: <45883@nixpkgs.nixlore.dev>
References: <45883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45883#issuecomment-1499119634
X-GitHub-Login: ssl19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
   guiSupport = "no";
   darwinSupport = true;
```
With these two overrides, this issue could be solved on macOS .

REF: https://hardselius.github.io/
